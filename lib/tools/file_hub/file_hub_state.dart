import 'dart:async';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:tool_lab/core/shared_file.dart';
import 'package:tool_lab/helpers/debug_log.dart';
import 'package:tool_lab/helpers/mime_type_helper.dart';
import 'package:tool_lab/helpers/temp_file_manager.dart';
import 'package:tool_lab/services/database_service.dart';
import 'package:tool_lab/services/sharing_service.dart';

import 'config.dart';
import 'hub_entry.dart';

/// A temp file or dir: [dir] relative to the session, [path] absolute.
typedef HubTempPath = ({String dir, String path});

class FileHubState extends ChangeNotifier {
  static const int _headLength = 4096;
  static const String _defaultPrefix = 'default:';
  static const String _autoOpenKey = 'auto_open';
  static const String _remoteImagesKey = 'remote_images';

  final List<HubEntry> _entries = [];
  final TempFileScope _scope = TempFileManager.createScope();
  int _nextId = 1;
  int? _selectedId;

  bool _settingsLoaded = false;
  bool _autoOpen = true;
  bool _remoteImages = false;
  final Map<String, String> _defaults = {};

  List<HubEntry> get entries => List.unmodifiable(_entries);
  bool get isEmpty => _entries.isEmpty;

  HubEntry? get selected =>
      _entries.where((e) => e.id == _selectedId).firstOrNull ??
      _entries.firstOrNull;

  HubEntry? byId(int id) => _entries.where((e) => e.id == id).firstOrNull;

  bool get autoOpen => _autoOpen;
  bool get remoteImages => _remoteImages;

  /// MIME type → handler id.
  Map<String, String> get defaults => Map.unmodifiable(_defaults);

  String get _toolId => FileHubTool.config.id;

  Future<void> loadSettings() async {
    if (_settingsLoaded) return;
    _settingsLoaded = true;
    try {
      final all = await DatabaseService.instance.getAllSettings(_toolId);
      _autoOpen = all[_autoOpenKey] != 'false';
      _remoteImages = all[_remoteImagesKey] == 'true';
      _defaults
        ..clear()
        ..addEntries(
          all.entries
              .where((e) => e.key.startsWith(_defaultPrefix))
              .map(
                (e) =>
                    MapEntry(e.key.substring(_defaultPrefix.length), e.value),
              ),
        );
      notifyListeners();
    } catch (e) {
      errorLog('[FileHubState] Failed to load settings: $e');
    }
  }

  String? defaultFor(HubEntry entry) => _defaults[entry.effectiveMime];

  Future<void> setDefault(String mime, String? handlerId) async {
    if (handlerId == null) {
      _defaults.remove(mime);
      await DatabaseService.instance.deleteSetting(
        _toolId,
        '$_defaultPrefix$mime',
      );
    } else {
      _defaults[mime] = handlerId;
      await DatabaseService.instance.setSetting(
        _toolId,
        '$_defaultPrefix$mime',
        handlerId,
      );
    }
    notifyListeners();
  }

  Future<void> setAutoOpen(bool value) async {
    _autoOpen = value;
    notifyListeners();
    await DatabaseService.instance.setSetting(_toolId, _autoOpenKey, '$value');
  }

  Future<void> setRemoteImages(bool value) async {
    _remoteImages = value;
    notifyListeners();
    await DatabaseService.instance.setSetting(
      _toolId,
      _remoteImagesKey,
      '$value',
    );
  }

  void select(HubEntry entry) {
    if (_selectedId == entry.id) return;
    _selectedId = entry.id;
    notifyListeners();
  }

  /// Adds and probes [files]; a file already listed is selected again
  /// instead of added twice.
  Future<List<HubEntry>> addFiles(
    List<SharedFile> files, {
    HubEntry? parent,
    String? ownedDir,
  }) async {
    final added = <HubEntry>[];
    for (final file in files) {
      final key = file.uri.toString();
      final existing = _entries
          .where((e) => e.source.uri.toString() == key)
          .firstOrNull;
      if (existing != null) {
        added.add(existing);
        continue;
      }
      final entry = HubEntry(
        id: _nextId++,
        source: file,
        parentName: parent?.name,
        parentId: parent?.id,
      );
      if (ownedDir != null) entry.tempDirs.add(ownedDir);
      _entries.add(entry);
      added.add(entry);
    }
    if (added.isNotEmpty) _selectedId = added.last.id;
    notifyListeners();
    await Future.wait(added.where((e) => !e.probed).map(_probe));
    return added;
  }

  /// A file already taken out of [parent], so it is not written out twice.
  HubEntry? childOf(HubEntry parent, String name, int? size) => _entries
      .where(
        (e) =>
            e.parentId == parent.id &&
            e.name == name &&
            e.localPath != null &&
            (size == null || e.size == null || e.size == size),
      )
      .firstOrNull;

  /// Stores bytes taken out of [parent] as a new entry.
  Future<HubEntry> addBytes(
    String name,
    Uint8List bytes, {
    required HubEntry parent,
    String? mimeType,
  }) async {
    final existing = childOf(parent, name, bytes.length);
    if (existing != null) {
      select(existing);
      return existing;
    }
    final dir = _newDir();
    final path = await _scope.createFile('$dir/${_safe(name)}', bytes: bytes);
    final added = await addFiles(
      [
        SharedFile(
          path: path,
          name: name,
          mimeType: mimeType ?? MimeTypeHelper.getMimeType(name),
        ),
      ],
      parent: parent,
      ownedDir: dir,
    );
    return added.single;
  }

  /// Adds a file a viewer wrote into a dir from [reservePath] or
  /// [reserveWorkDir]; the entry takes over [ownedDir].
  Future<HubEntry> addLocalFile(
    String path,
    String name, {
    required HubEntry parent,
    required String ownedDir,
  }) async {
    final added = await addFiles(
      [
        SharedFile(
          path: path,
          name: name,
          mimeType: MimeTypeHelper.getMimeType(name),
        ),
      ],
      parent: parent,
      ownedDir: ownedDir,
    );
    return added.single;
  }

  /// An empty temp file for a viewer to write [name] into.
  Future<HubTempPath> reservePath(String name) async {
    final dir = _newDir();
    final path = await _scope.createFile('$dir/${_safe(name)}');
    return (dir: dir, path: path);
  }

  /// A fresh work dir for [owner]; the one it had before is dropped.
  Future<HubTempPath> reserveWorkDir(HubEntry owner) async {
    final previous = _workDirs.remove(owner.id);
    if (previous != null) {
      owner.tempDirs.remove(previous);
      await _deleteUnshared(previous);
    }
    final dir = _newDir();
    final path = '${(await TempFileManager.sessionDir).path}/$dir';
    await Directory(path).create(recursive: true);
    _workDirs[owner.id] = dir;
    owner.tempDirs.add(dir);
    return (dir: dir, path: path);
  }

  final Map<int, String> _workDirs = {};

  static const String _area = 'file_hub';

  String _newDir() => '$_area/${_nextId++}';

  static String _safe(String name) {
    final safe = name.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
    return safe.isEmpty ? 'file' : safe;
  }

  Future<void> _deleteUnshared(String dir) async {
    if (_entries.any((e) => e.tempDirs.contains(dir))) return;
    await _scope.deleteDir(dir);
  }

  Future<void> _probe(HubEntry entry) async {
    try {
      final contentUri = entry.source.contentUri;
      if (entry.localPath == null && contentUri != null) {
        final (size, head) = await SharingService.instance.probe(
          contentUri,
          headLength: _headLength,
        );
        entry.size = size;
        entry.head = head;
      } else {
        final file = File(entry.localPath ?? entry.source.path);
        entry.size = await file.length();
        final raf = await file.open();
        try {
          entry.head = await raf.read(_headLength);
        } finally {
          await raf.close();
        }
      }
      entry.sniffedMime = MimeTypeHelper.detectFromMagicBytes(entry.head);
    } catch (e) {
      errorLog('[FileHubState] Failed to probe ${entry.name}: $e');
    }
    entry.probed = true;
    notifyListeners();
  }

  /// A path to read [entry] from without copying it: the file itself, or on
  /// Android a descriptor onto the stream. Only a pipe-only provider forces
  /// a copy. Not for writing or for other apps.
  Future<String?> readablePath(HubEntry entry) async {
    final existing = entry.localPath ?? entry.descriptor?.path;
    if (existing != null) return existing;
    final uri = entry.source.contentUri;
    if (uri != null) {
      final opened = await SharingService.instance.openDescriptor(uri);
      if (opened != null) {
        final current = entry.descriptor;
        if (current != null || !_entries.contains(entry)) {
          unawaited(SharingService.instance.closeDescriptor(opened));
          return current?.path;
        }
        entry.descriptor = opened;
        return opened.path;
      }
    }
    return localPath(entry);
  }

  /// A real file for [entry]; a stream is copied once into the entry's own
  /// temp dir and reused after.
  Future<String?> localPath(HubEntry entry) async {
    final existing = entry.localPath;
    if (existing != null) return existing;
    entry.busy = true;
    notifyListeners();
    try {
      final dir = _newDir();
      final data = await SharingService.instance.materialize(
        SharedData.single(entry.source),
        targetDir: '${(await TempFileManager.sessionDir).path}/$dir',
      );
      final path = data.firstFile?.path;
      if (path != null && path.isNotEmpty) {
        entry.tempDirs.add(dir);
        if (!_entries.contains(entry)) await _deleteUnshared(dir);
        entry.localPath = path;
      }
      return entry.localPath;
    } finally {
      entry.busy = false;
      notifyListeners();
    }
  }

  Future<void> computeHash(HubEntry entry) async {
    final path = await readablePath(entry);
    if (path == null) return;
    entry.busy = true;
    notifyListeners();
    try {
      entry.sha256 = await compute(_sha256OfFile, path);
    } catch (e) {
      errorLog('[FileHubState] Failed to hash ${entry.name}: $e');
    } finally {
      entry.busy = false;
      notifyListeners();
    }
  }

  /// Drops [entry] with its descriptor and the copies no other entry uses.
  Future<void> remove(HubEntry entry) async {
    _entries.remove(entry);
    _workDirs.remove(entry.id);
    if (_selectedId == entry.id) _selectedId = null;
    notifyListeners();
    _closeDescriptor(entry);
    final dirs = entry.tempDirs.toList();
    entry.tempDirs.clear();
    for (final dir in dirs) {
      await _deleteUnshared(dir);
    }
  }

  void _closeDescriptor(HubEntry entry) {
    final descriptor = entry.descriptor;
    entry.descriptor = null;
    if (descriptor != null) {
      unawaited(SharingService.instance.closeDescriptor(descriptor));
    }
  }

  /// Drops every file and the hub's temp copies, when the tool closes.
  Future<void> release() async {
    _entries.forEach(_closeDescriptor);
    _entries.clear();
    _workDirs.clear();
    _selectedId = null;
    notifyListeners();
    await _scope.deleteDir(_area);
  }
}

Future<String> _sha256OfFile(String path) async {
  final digest = await sha256.bind(File(path).openRead()).first;
  return digest.toString();
}
