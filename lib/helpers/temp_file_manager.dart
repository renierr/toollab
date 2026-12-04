import 'dart:async';
import 'package:tool_lab/helpers/debug_log.dart';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

// ---------------------------------------------------------------------------
// Private raw I/O — no tracking, shared by both global and scope APIs
// ---------------------------------------------------------------------------

String _sessionPath(Directory dir, String name) => '${dir.path}/$name';

Future<String> _rawCreateFile(String name, {Uint8List? bytes}) async {
  final dir = await TempFileManager.sessionDir;
  final file = File(_sessionPath(dir, name));
  await file.create(recursive: true);
  if (bytes != null) await file.writeAsBytes(bytes);
  return file.path;
}

Future<File> _rawResolveFile(String name) async {
  final dir = await TempFileManager.sessionDir;
  return File(_sessionPath(dir, name));
}

Future<Uint8List> _rawReadFile(String name) async {
  return await (await _rawResolveFile(name)).readAsBytes();
}

Future<void> _rawDeleteFile(String name) async {
  final file = await _rawResolveFile(name);
  if (await file.exists()) await file.delete();
}

// ---------------------------------------------------------------------------
// Scope — per-widget/controller tracking
// ---------------------------------------------------------------------------

/// A scope that tracks temp files created within a widget/controller lifecycle.
/// Call [cleanTracked] on dispose to remove only this scope's files.
class TempFileScope {
  final List<String> _tracked = [];
  final List<Directory> _adjacent = [];

  Future<String> createFile(String name, {Uint8List? bytes}) async {
    final path = await _rawCreateFile(name, bytes: bytes);
    if (!_tracked.contains(name)) _tracked.add(name);
    return path;
  }

  /// Stages next to the destination so replacement works across filesystems.
  Future<void> replaceAtomically(File destination, Uint8List bytes) async {
    final dir = await destination.parent.createTemp('.tool_lab_atomic_');
    _adjacent.add(dir);
    try {
      final staged = File('${dir.path}/data');
      await staged.writeAsBytes(bytes, flush: true);
      await staged.rename(destination.path);
    } finally {
      try {
        await _cleanAdjacent(dir);
        _adjacent.remove(dir);
      } catch (e) {
        errorLog('TempFileScope: atomic staging cleanup: $e');
      }
    }
  }

  Future<void> _cleanAdjacent(Directory dir) async {
    final staged = File('${dir.path}/data');
    if (await staged.exists()) await staged.delete();
    if (await dir.exists()) await dir.delete();
  }

  /// Registers a file already written into the session dir by native code
  /// (e.g. the Android streaming picker) so it shares this scope's lifecycle.
  void track(String name) {
    if (!_tracked.contains(name)) _tracked.add(name);
  }

  Future<Uint8List> readFile(String name) => _rawReadFile(name);

  Future<File> resolveFile(String name) => _rawResolveFile(name);

  Future<void> deleteFile(String name) async {
    await _rawDeleteFile(name);
    _tracked.remove(name);
  }

  /// Deletes the session directory [name] with everything in it.
  Future<void> deleteDir(String name) async {
    final dir = Directory(_sessionPath(await TempFileManager.sessionDir, name));
    if (await dir.exists()) await dir.delete(recursive: true);
    _tracked.removeWhere((t) => t == name || t.startsWith('$name/'));
  }

  Future<void> cleanTracked() async {
    for (final name in _tracked.toList()) {
      await _rawDeleteFile(name);
    }
    _tracked.clear();
    for (final dir in _adjacent.toList()) {
      await _cleanAdjacent(dir);
      _adjacent.remove(dir);
    }
  }

  int get trackedCount => _tracked.length + _adjacent.length;

  Future<int> trackedBytes() async {
    int total = 0;
    for (final name in _tracked) {
      try {
        final file = await _rawResolveFile(name);
        if (await file.exists()) total += await file.length();
      } catch (_) {}
    }
    for (final dir in _adjacent) {
      try {
        final file = File('${dir.path}/data');
        if (await file.exists()) total += await file.length();
      } catch (_) {}
    }
    return total;
  }
}

class TempFileManager {
  TempFileManager._();

  static Directory? _baseDir;
  static Directory? _sessionDir;
  static final List<String> _globalTracked = [];

  static String get _namespace => 'tool_lab';

  static Future<Directory> get _base async {
    if (_baseDir != null) return _baseDir!;
    final root = await getTemporaryDirectory();
    _baseDir = Directory('${root.path}/$_namespace');
    await _baseDir!.create(recursive: true);
    return _baseDir!;
  }

  static Future<Directory> get sessionDir async {
    _sessionDir ??= await _createSession();
    return _sessionDir!;
  }

  /// Creates a new session dir. Orphan cleanup runs in background.
  static Future<void> init() async {
    final base = await _base;
    _sessionDir = await _openSession(base);
    unawaited(_cleanupOrphans(base));
  }

  /// Async on purpose: this runs during startup, and a sync directory listing
  /// would stall the first frames on whatever the temp dir happens to hold.
  static Future<void> _cleanupOrphans(Directory base) async {
    try {
      await for (final entry in base.list()) {
        if (entry is Directory &&
            entry.path != _sessionDir?.path &&
            !await _isLive(entry)) {
          unawaited(entry.delete(recursive: true));
        }
      }
    } catch (e) {
      errorLog('TempFileManager: orphan cleanup error: $e');
    }
  }

  static Future<Directory> _createSession() => _base.then(_openSession);

  static const String _lockName = '.lock';

  /// Held while the process runs, so other processes of the app (Android
  /// tool processes, a second desktop window) skip this session as live.
  static RandomAccessFile? _sessionLock;

  static Future<Directory> _openSession(Directory base) async {
    final dir = Directory(
      '${base.path}/${DateTime.now().millisecondsSinceEpoch}_$pid',
    );
    await dir.create(recursive: true);
    try {
      final lock = await File(
        '${dir.path}/$_lockName',
      ).open(mode: FileMode.write);
      await lock.lock(FileLock.exclusive);
      _sessionLock = lock;
    } catch (e) {
      errorLog('TempFileManager: session lock failed: $e');
    }
    return dir;
  }

  static Future<void> _releaseLock() async {
    final lock = _sessionLock;
    _sessionLock = null;
    try {
      await lock?.close();
    } catch (_) {}
  }

  static Future<bool> _isLive(Directory dir) async {
    final file = File('${dir.path}/$_lockName');
    if (!await file.exists()) {
      // A session from before locks existed, or one being created right now.
      final age = DateTime.now().difference((await dir.stat()).modified);
      return age < const Duration(minutes: 1);
    }
    RandomAccessFile? probe;
    try {
      probe = await file.open(mode: FileMode.append);
      await probe.lock(FileLock.exclusive);
      return false;
    } catch (_) {
      return true;
    } finally {
      await probe?.close();
    }
  }

  // ---------------------------------------------------------------------------
  // Global API – for StatelessWidgets / static helpers
  // ---------------------------------------------------------------------------

  static Future<String> createFile(String name, {Uint8List? bytes}) async {
    final path = await _rawCreateFile(name, bytes: bytes);
    if (!_globalTracked.contains(name)) _globalTracked.add(name);
    return path;
  }

  static Future<Uint8List> readFile(String name) => _rawReadFile(name);

  static Future<File> resolveFile(String name) => _rawResolveFile(name);

  static Future<void> deleteFile(String name) async {
    await _rawDeleteFile(name);
    _globalTracked.remove(name);
  }

  static Future<void> cleanTracked() async {
    for (final name in _globalTracked.toList()) {
      await _rawDeleteFile(name);
    }
    _globalTracked.clear();
  }

  static int get trackedCount => _globalTracked.length;

  static Future<int> trackedBytes() async {
    int total = 0;
    for (final name in _globalTracked) {
      try {
        final file = await _rawResolveFile(name);
        if (await file.exists()) total += await file.length();
      } catch (_) {}
    }
    return total;
  }

  // ---------------------------------------------------------------------------
  // Scope API
  // ---------------------------------------------------------------------------

  static TempFileScope createScope() => TempFileScope();

  // ---------------------------------------------------------------------------
  // Session-level cleanup
  // ---------------------------------------------------------------------------

  static Future<void> cleanSession() async {
    await _releaseLock();
    if (_sessionDir != null && await _sessionDir!.exists()) {
      await _sessionDir!.delete(recursive: true);
    }
    _globalTracked.clear();
    _sessionDir = null;
    _baseDir = null;
  }

  static Future<void> cleanAll() async {
    _globalTracked.clear();
    final own = _sessionDir;
    _sessionDir = null;
    await _releaseLock();
    if (own != null && await own.exists()) await own.delete(recursive: true);
    await init();
  }
}
