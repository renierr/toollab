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

class FileHubState extends ChangeNotifier {
  static const int _headLength = 4096;
  static const String _defaultPrefix = 'default:';
  static const String _autoOpenKey = 'auto_open';
  static const String _remoteImagesKey = 'remote_images';

  final List<HubEntry> _entries = [];
  TempFileScope _scope = TempFileManager.createScope();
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
    String? parentName,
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
        parentName: parentName,
      );
      _entries.add(entry);
      added.add(entry);
    }
    if (added.isNotEmpty) _selectedId = added.last.id;
    notifyListeners();
    await Future.wait(added.where((e) => !e.probed).map(_probe));
    return added;
  }

  /// Stores bytes taken out of a container as a new entry.
  Future<HubEntry> addBytes(
    String name,
    Uint8List bytes, {
    required String parentName,
    String? mimeType,
  }) async {
    final path = await _scope.createFile(_tempName(name), bytes: bytes);
    final added = await addFiles([
      SharedFile(
        path: path,
        name: name,
        mimeType: mimeType ?? MimeTypeHelper.getMimeType(name),
      ),
    ], parentName: parentName);
    return added.single;
  }

  /// Adds a file a viewer already wrote to a path from [reservePath].
  Future<HubEntry> addLocalFile(
    String path,
    String name, {
    required String parentName,
  }) async {
    final added = await addFiles([
      SharedFile(
        path: path,
        name: name,
        mimeType: MimeTypeHelper.getMimeType(name),
      ),
    ], parentName: parentName);
    return added.single;
  }

  /// A tracked, empty temp file for a viewer to write into.
  Future<String> reservePath(String name) => _scope.createFile(_tempName(name));

  /// A fresh directory in the session dir; register files written there
  /// with [trackTemp].
  Future<String> reserveWorkDir() async {
    final marker = await _scope.createFile('file_hub/${_nextId++}/.work');
    return File(marker).parent.path;
  }

  Future<void> trackTemp(String absolutePath) async {
    final session = (await TempFileManager.sessionDir).path;
    if (absolutePath.startsWith(session)) {
      _scope.track(absolutePath.substring(session.length + 1));
    }
  }

  String _tempName(String name) {
    final safe = name.replaceAll(RegExp(r'[\\/:*?"<>|]'), '_');
    return 'file_hub/${_nextId++}/${safe.isEmpty ? 'file' : safe}';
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

  /// A local path for [entry]; a stream is copied once and reused after.
  Future<String?> localPath(HubEntry entry) async {
    final existing = entry.localPath;
    if (existing != null) return existing;
    entry.busy = true;
    notifyListeners();
    try {
      final data = await SharingService.instance.materialize(
        SharedData.single(entry.source),
      );
      final path = data.firstFile?.path;
      if (path != null && path.isNotEmpty) entry.localPath = path;
      return entry.localPath;
    } finally {
      entry.busy = false;
      notifyListeners();
    }
  }

  Future<void> computeHash(HubEntry entry) async {
    final path = await localPath(entry);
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

  void remove(HubEntry entry) {
    _entries.remove(entry);
    if (_selectedId == entry.id) _selectedId = null;
    notifyListeners();
  }

  /// Drops every file and the hub's temp copies, when the tool closes.
  Future<void> release() async {
    _entries.clear();
    _selectedId = null;
    final scope = _scope;
    _scope = TempFileManager.createScope();
    notifyListeners();
    await scope.cleanTracked();
  }
}

Future<String> _sha256OfFile(String path) async {
  final digest = await sha256.bind(File(path).openRead()).first;
  return digest.toString();
}
