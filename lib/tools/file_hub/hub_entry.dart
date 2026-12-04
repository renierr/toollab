import 'dart:convert';
import 'dart:typed_data';

import 'package:tool_lab/core/shared_file.dart';
import 'package:tool_lab/services/sharing_service.dart';

/// One file in the hub. Mutated only by `FileHubState`.
class HubEntry {
  final int id;
  final SharedFile source;

  /// Container (mail, archive) this file was taken from.
  final String? parentName;
  final int? parentId;

  int? size;
  Uint8List head = Uint8List(0);
  String? sniffedMime;
  bool probed = false;

  /// A real file: the original, or a copy of a stream.
  String? localPath;

  /// Android: an open descriptor onto the stream, read without a copy.
  SharedDescriptor? descriptor;

  /// Session temp dirs holding this entry's copies; deleted with the entry
  /// unless another entry still uses them.
  final Set<String> tempDirs = {};

  String? sha256;
  bool busy = false;

  HubEntry({
    required this.id,
    required this.source,
    this.parentName,
    this.parentId,
  }) : localPath = source.needsCopy ? null : source.path;

  String get name => source.name;

  String get extension {
    final dot = name.lastIndexOf('.');
    return dot < 0 || dot == name.length - 1
        ? ''
        : name.substring(dot + 1).toLowerCase();
  }

  String get declaredMime => source.mimeType.toLowerCase();

  /// Signature wins over a generic or missing declared type.
  String get effectiveMime {
    final sniffed = sniffedMime;
    if (sniffed == null) return declaredMime;
    if (declaredMime == 'application/octet-stream' || declaredMime.isEmpty) {
      return sniffed;
    }
    return mimeMismatch ? sniffed : declaredMime;
  }

  /// Content and name disagree, e.g. a PNG named `.pdf`.
  bool get mimeMismatch {
    final sniffed = sniffedMime;
    if (sniffed == null || declaredMime == 'application/octet-stream') {
      return false;
    }
    return _family(sniffed) != _family(declaredMime);
  }

  static const _zipContainers = {
    'application/zip',
    'application/java-archive',
    'application/epub+zip',
    'application/vnd.android.package-archive',
  };

  static String _family(String mime) {
    if (_zipContainers.contains(mime) ||
        mime.contains('openxmlformats') ||
        mime.contains('opendocument')) {
      return 'zip';
    }
    if (mime.contains('xml') || mime.contains('svg') || mime == 'text/html') {
      return 'markup';
    }
    if (mime == 'application/gzip' || mime == 'application/x-gzip') {
      return 'gzip';
    }
    return mime.split('/').first;
  }

  /// No NUL bytes and valid UTF-8 in the sampled head.
  bool get looksLikeText {
    if (head.isEmpty) return false;
    if (head.contains(0)) return false;
    // A sample may cut a multi-byte sequence; drop up to three trailing bytes.
    for (var cut = 0; cut <= 3 && cut < head.length; cut++) {
      try {
        utf8.decode(Uint8List.sublistView(head, 0, head.length - cut));
        return true;
      } on FormatException {
        continue;
      }
    }
    return false;
  }

  /// The file as tools receive it: local copy when present, typed by content.
  SharedFile toSharedFile({required bool streamable}) {
    final path = localPath;
    if (streamable && source.contentUri != null && path == null) {
      return SharedFile(
        path: '',
        name: name,
        mimeType: effectiveMime,
        contentUri: source.contentUri,
        origin: source.origin,
      );
    }
    return withPath(path ?? source.path);
  }

  SharedFile withPath(String path) => SharedFile(
    path: path,
    name: name,
    mimeType: effectiveMime,
    origin: source.origin,
  );
}
