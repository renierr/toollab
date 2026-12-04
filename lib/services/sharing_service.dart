import 'dart:async';
import 'package:tool_lab/helpers/debug_log.dart';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:tool_lab/core/tool_model.dart';
import 'package:tool_lab/core/tool_registry.dart';
import 'package:tool_lab/services/database_service.dart';
import 'package:tool_lab/helpers/mime_type_helper.dart';
import 'package:tool_lab/helpers/temp_file_manager.dart';

/// An open Android file descriptor, readable through [path] in this process.
class SharedDescriptor {
  final int fd;
  final String path;

  const SharedDescriptor({required this.fd, required this.path});
}

class SharingService {
  static const _channel = MethodChannel('de.renier.tool_lab/sharing');

  static final SharingService instance = SharingService._();

  static List<String> startupArgs = [];

  final _sharedFileStreamController = StreamController<SharedFile>.broadcast();
  final _sharedFilesStreamController = StreamController<SharedData>.broadcast();
  final _resolvedStreamController = StreamController<SharedData>.broadcast();

  /// Raw arrivals, possibly still unread streams; the app routes these.
  Stream<SharedData> get onSharedData => _sharedFilesStreamController.stream;

  /// A share after the app routed it, with a readable [SharedFile.path]:
  /// for open tool pages that load whatever arrives.
  Stream<SharedData> get onResolvedData => _resolvedStreamController.stream;

  /// First file of [onResolvedData].
  Stream<SharedFile> get onSharedFile => _sharedFileStreamController.stream;

  SharingService._() {
    if (Platform.isAndroid) {
      _channel.setMethodCallHandler(_handleMethodCall);
    }
  }

  Future<void> _handleMethodCall(MethodCall call) async {
    if (call.method == 'onSharedFile') {
      final map = call.arguments as Map?;
      if (map != null) {
        _sharedFilesStreamController.add(
          SharedData.single(SharedFile.fromMap(map)),
        );
      }
    } else if (call.method == 'onSharedFiles') {
      final list = call.arguments as List?;
      if (list != null) {
        final files = list
            .map((item) => SharedFile.fromMap(item as Map))
            .toList();
        if (files.isNotEmpty) {
          _sharedFilesStreamController.add(SharedData(files));
        }
      }
    }
  }

  void announce(SharedData data) {
    final local = data.files.where((f) => !f.needsCopy).toList();
    if (local.isEmpty) return;
    _resolvedStreamController.add(SharedData(local, text: data.text));
    _sharedFileStreamController.add(local.first);
  }

  final Map<String, List<SharedDescriptor>> _toolDescriptors = {};

  /// [data] as [tool] reads it: streams pass through to a tool that takes
  /// them, a tool that reads paths gets descriptors, any other one copy in
  /// the temp session. Descriptors close with [releaseFor].
  Future<SharedData> resolveFor(ToolModel tool, SharedData data) async {
    if (tool.acceptsContentUris || !data.files.any((f) => f.needsCopy)) {
      return data;
    }
    final files = <SharedFile>[];
    for (final file in data.files) {
      final uri = file.contentUri;
      if (!file.needsCopy || uri == null) {
        files.add(file);
        continue;
      }
      final descriptor = tool.readsDescriptorPaths
          ? await openDescriptor(uri)
          : null;
      if (descriptor == null) {
        files.addAll((await materialize(SharedData.single(file))).files);
        continue;
      }
      (_toolDescriptors[tool.id] ??= []).add(descriptor);
      files.add(
        SharedFile(
          path: descriptor.path,
          name: file.name,
          mimeType: file.mimeType,
          origin: file.origin,
          contentUri: uri,
        ),
      );
    }
    return SharedData(files, text: data.text);
  }

  /// A path onto [uri] owned by the tool [toolId], closed with it; one copy
  /// in the temp session when the provider only offers a pipe.
  Future<String?> readablePathFor(
    String toolId,
    String uri, {
    required String name,
    required String mimeType,
  }) async {
    final descriptor = await openDescriptor(uri);
    if (descriptor != null) {
      (_toolDescriptors[toolId] ??= []).add(descriptor);
      return descriptor.path;
    }
    final copied = await materialize(
      SharedData.single(
        SharedFile(path: '', name: name, mimeType: mimeType, contentUri: uri),
      ),
    );
    return copied.firstFile?.path;
  }

  /// [uri] read whole into memory, leaving neither descriptor nor copy.
  Future<Uint8List> readContentBytes(String uri) async {
    final descriptor = await openDescriptor(uri);
    if (descriptor != null) {
      try {
        return await File(descriptor.path).readAsBytes();
      } finally {
        await closeDescriptor(descriptor);
      }
    }
    final copy = (await materialize(
      SharedData.single(
        SharedFile(
          path: '',
          name: 'stream',
          mimeType: 'application/octet-stream',
          contentUri: uri,
        ),
      ),
    )).firstFile?.path;
    if (copy == null) throw FileSystemException('Cannot read', uri);
    try {
      return await File(copy).readAsBytes();
    } finally {
      await File(copy).delete();
    }
  }

  /// Closes the descriptors [resolveFor] opened for the tool [toolId].
  Future<void> releaseFor(String toolId) async {
    final descriptors = _toolDescriptors.remove(toolId) ?? const [];
    for (final descriptor in descriptors) {
      await closeDescriptor(descriptor);
    }
  }

  Future<SharedData?> getInitialSharedData() async {
    // 1. Check Windows / Desktop Startup Arguments
    if (startupArgs.isNotEmpty) {
      // `--tool=<id>` (desktop "Open in File Hub" entries) skips the chooser.
      const toolFlag = '--tool=';
      final toolId = startupArgs
          .where((a) => a.startsWith(toolFlag))
          .map((a) => a.substring(toolFlag.length))
          .firstOrNull;
      final targetRoute = ToolRegistry.all
          .where((t) => t.id == toolId)
          .firstOrNull
          ?.route;
      final files = <SharedFile>[];
      for (final arg in startupArgs.where((a) => !a.startsWith(toolFlag))) {
        final file = File(arg);
        try {
          if (await file.exists()) {
            final name = file.path.split(Platform.pathSeparator).last;
            final mimeType = MimeTypeHelper.getMimeType(file.path);
            files.add(
              SharedFile(
                path: file.path,
                name: name,
                mimeType: mimeType,
                targetRoute: targetRoute,
              ),
            );
          }
        } catch (e) {
          errorLog('[SharingService] Failed to check startup file: $e');
        }
      }
      if (files.isNotEmpty) {
        return SharedData(files);
      }
    }

    // 2. Check Android Initial Shared Files
    if (!Platform.isAndroid) return null;
    try {
      final list = await _channel.invokeMethod<List>('getSharedFiles');
      if (list != null && list.isNotEmpty) {
        final files = list
            .map((map) => SharedFile.fromMap(map as Map))
            .toList();
        return SharedData(files);
      }
      // Fallback to single shared file
      final map = await _channel.invokeMethod<Map>('getSharedFile');
      if (map != null) {
        return SharedData.single(SharedFile.fromMap(map));
      }
    } catch (e) {
      errorLog('[SharingService] Failed to get shared files from channel: $e');
    }

    return null;
  }

  /// Android: a seekable path onto [uri] without a copy, or null when the
  /// provider only offers a pipe. Release it with [closeDescriptor].
  Future<SharedDescriptor?> openDescriptor(String uri) async {
    try {
      final result = await _channel.invokeMapMethod<String, Object?>(
        'openDescriptor',
        {'uri': uri},
      );
      if (result == null) return null;
      return SharedDescriptor(
        fd: result['fd']! as int,
        path: result['path']! as String,
      );
    } catch (e) {
      errorLog('[SharingService] Failed to open $uri: $e');
      return null;
    }
  }

  Future<void> closeDescriptor(SharedDescriptor descriptor) async {
    try {
      await _channel.invokeMethod('closeDescriptor', {'fd': descriptor.fd});
    } catch (e) {
      errorLog('[SharingService] Failed to close fd ${descriptor.fd}: $e');
    }
  }

  /// Copies streamed shares for tools that need a local file, into
  /// [targetDir] when given so the caller's temp cleanup covers the copy.
  Future<SharedData> materialize(SharedData data, {String? targetDir}) async {
    if (!data.files.any((f) => f.needsCopy)) return data;
    targetDir ??=
        '${(await TempFileManager.sessionDir).path}/shared/'
        '${DateTime.now().microsecondsSinceEpoch}';
    final files = <SharedFile>[];
    for (final file in data.files) {
      if (!file.needsCopy) {
        files.add(file);
        continue;
      }
      try {
        final path = await _channel.invokeMethod<String>('materialize', {
          'uri': file.contentUri,
          'name': file.name,
          'targetDir': targetDir,
        });
        if (path == null) continue;
        files.add(
          SharedFile(
            path: path,
            name: file.name,
            mimeType: file.mimeType,
            origin: file.origin,
          ),
        );
      } catch (e) {
        errorLog('[SharingService] Failed to copy ${file.name}: $e');
      }
    }
    return SharedData(files, text: data.text);
  }

  /// Android: size and the first [headLength] bytes of a `content://` URI,
  /// read without copying the file.
  Future<(int?, Uint8List)> probe(String uri, {int headLength = 4096}) async {
    try {
      final result = await _channel.invokeMapMethod<String, Object?>('probe', {
        'uri': uri,
        'length': headLength,
      });
      return (
        (result?['size'] as num?)?.toInt(),
        result?['head'] as Uint8List? ?? Uint8List(0),
      );
    } catch (e) {
      errorLog('[SharingService] Failed to probe $uri: $e');
      return (null, Uint8List(0));
    }
  }

  Future<SharedFile?> getInitialSharedFile() async {
    final data = await getInitialSharedData();
    return data?.firstFile;
  }

  Future<void> clearSharedData() async {
    if (!Platform.isAndroid) {
      // Startup args are re-read on every resume; consume them once.
      startupArgs = [];
      return;
    }
    try {
      await _channel.invokeMethod('clearSharedFiles');
    } catch (e) {
      errorLog('[SharingService] Failed to clear shared files: $e');
    }
  }

  Future<void> clearSharedFile() async {
    await clearSharedData();
  }

  List<ToolModel> getMatchingTools(SharedFile file) {
    final mime = file.mimeType.toLowerCase();
    final ext = _fileExtension(file.name);
    final matching = <ToolModel>[];
    for (final tool in ToolRegistry.all) {
      if (tool.shareTarget == null) continue;
      final mimeMatch = tool.shareTarget!.accept.any(
        (pattern) => _mimeTypeMatches(mime, pattern.toLowerCase()),
      );
      // Extension match covers files whose resolved MIME does not match a
      // tool's declared accepts (cross-platform MIME resolution is unreliable,
      // e.g. tracker modules resolve to audio/x-mod, not octet-stream).
      final extMatch =
          ext != null && tool.fileExtensions.any((e) => e.toLowerCase() == ext);
      if (mimeMatch || extMatch) matching.add(tool);
    }
    return matching;
  }

  String? _fileExtension(String name) {
    final dot = name.lastIndexOf('.');
    if (dot < 0 || dot == name.length - 1) return null;
    return name.substring(dot + 1).toLowerCase();
  }

  bool _mimeTypeMatches(String mime, String pattern) {
    if (mime == pattern) return true;
    if (pattern == '*/*') return true;
    if (pattern.endsWith('/*')) {
      final category = pattern.substring(0, pattern.length - 2);
      if (mime.startsWith('$category/')) return true;
    }
    return false;
  }

  Future<String?> getDefaultTool(String mimeType) async {
    try {
      return await DatabaseService.instance.getSetting(
        'sharing_service',
        'default_tool_$mimeType',
      );
    } catch (e) {
      errorLog('[SharingService] Failed to get default tool: $e');
      return null;
    }
  }

  Future<void> setDefaultTool(String mimeType, String toolId) async {
    try {
      await DatabaseService.instance.setSetting(
        'sharing_service',
        'default_tool_$mimeType',
        toolId,
      );
    } catch (e) {
      errorLog('[SharingService] Failed to set default tool: $e');
    }
  }

  Future<Map<String, String>> getAllDefaultTools() async {
    try {
      final all = await DatabaseService.instance.getAllSettings(
        'sharing_service',
      );
      return {
        for (final entry in all.entries)
          if (entry.key.startsWith('default_tool_'))
            entry.key.substring('default_tool_'.length): entry.value,
      };
    } catch (e) {
      errorLog('[SharingService] Failed to get default tools: $e');
      return {};
    }
  }

  Future<void> clearAllDefaultTools() async {
    try {
      await DatabaseService.instance.deleteAllSettings('sharing_service');
    } catch (e) {
      errorLog('[SharingService] Failed to clear default tools: $e');
    }
  }
}
