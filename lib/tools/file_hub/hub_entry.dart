import 'dart:convert';
import 'dart:typed_data';

import 'package:tool_lab/core/shared_file.dart';

/// One file in the hub. Mutated only by `FileHubState`.
class HubEntry {
  final int id;
  final SharedFile source;

  /// Name of the container (mail, archive) this file was taken from.
  final String? parentName;

  int? size;
  Uint8List head = Uint8List(0);
  String? sniffedMime;
  bool probed = false;
  String? localPath;
  String? sha256;
  bool busy = false;

  HubEntry({required this.id, required this.source, this.parentName})
    : localPath = source.needsCopy ? null : source.path;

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
    return SharedFile(
      path: path ?? source.path,
      name: name,
      mimeType: effectiveMime,
      origin: source.origin,
    );
  }
}
