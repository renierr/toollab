import 'dart:io';
import 'dart:isolate';

import 'package:archive/archive.dart';

enum ArchiveKind { zip, tar, gzip, bzip2, xz }

class ArchiveEntryInfo {
  final String name;
  final int size;
  final bool isDirectory;
  final DateTime? modified;

  const ArchiveEntryInfo({
    required this.name,
    required this.size,
    required this.isDirectory,
    required this.modified,
  });

  String get baseName {
    final trimmed = name.endsWith('/')
        ? name.substring(0, name.length - 1)
        : name;
    return trimmed.split('/').last;
  }
}

class ArchiveListing {
  /// [ArchiveKind.tar] once a compressed tar is unpacked.
  final ArchiveKind kind;
  final List<ArchiveEntryInfo> entries;

  /// The file entries are extracted from: the unpacked tar for `.tgz`.
  final String containerPath;

  /// Set for single-file compressors (`.gz`, `.bz2`, `.xz`) around a non-tar
  /// payload: the decompressed file, already on disk.
  final String? singleFilePath;

  const ArchiveListing(
    this.kind,
    this.entries, {
    required this.containerPath,
    this.singleFilePath,
  });
}

class ArchivePasswordRequired implements Exception {
  const ArchivePasswordRequired();
}

/// Reads archives from disk on a background isolate. Compressed tars are
/// unpacked once into [workDir] and listed from there.
class ArchiveReader {
  ArchiveReader._();

  static ArchiveKind? kindFor(String name, String mimeType) {
    final lower = name.toLowerCase();
    if (mimeType == 'application/zip' ||
        lower.endsWith('.zip') ||
        lower.endsWith('.jar') ||
        lower.endsWith('.apk') ||
        lower.endsWith('.epub')) {
      return ArchiveKind.zip;
    }
    if (mimeType == 'application/x-tar' || lower.endsWith('.tar')) {
      return ArchiveKind.tar;
    }
    if (mimeType == 'application/gzip' ||
        lower.endsWith('.gz') ||
        lower.endsWith('.tgz')) {
      return ArchiveKind.gzip;
    }
    if (lower.endsWith('.bz2') || lower.endsWith('.tbz2')) {
      return ArchiveKind.bzip2;
    }
    if (lower.endsWith('.xz') || lower.endsWith('.txz')) return ArchiveKind.xz;
    return null;
  }

  static Future<ArchiveListing> list({
    required String path,
    required String name,
    required ArchiveKind kind,
    required String workDir,
    String? password,
  }) => Isolate.run(() => _list(path, name, kind, workDir, password));

  /// Writes entry [entryName] to [targetPath]; [path] is the listing's
  /// [ArchiveListing.containerPath] and [kind] its [ArchiveListing.kind].
  static Future<void> extract({
    required String path,
    required ArchiveKind kind,
    required String entryName,
    required String targetPath,
    String? password,
  }) => Isolate.run(() {
    final input = InputFileStream(path);
    try {
      final archive = _decodeContainer(input, kind, password);
      final file = archive.find(entryName);
      if (file == null) throw StateError('Entry not found: $entryName');
      final output = OutputFileStream(targetPath);
      try {
        file.writeContent(output);
      } finally {
        output.closeSync();
      }
    } finally {
      input.closeSync();
    }
  });

  static Archive _decodeContainer(
    InputStream input,
    ArchiveKind kind,
    String? password,
  ) {
    try {
      return kind == ArchiveKind.zip
          ? ZipDecoder().decodeStream(input, password: password)
          : TarDecoder().decodeStream(input);
    } on ArchivePasswordException {
      throw const ArchivePasswordRequired();
    }
  }

  static ArchiveListing _list(
    String path,
    String name,
    ArchiveKind kind,
    String workDir,
    String? password,
  ) {
    if (kind == ArchiveKind.zip || kind == ArchiveKind.tar) {
      final input = InputFileStream(path);
      try {
        return ArchiveListing(
          kind,
          _entries(_decodeContainer(input, kind, password)),
          containerPath: path,
        );
      } finally {
        input.closeSync();
      }
    }

    final outPath = '$workDir${Platform.pathSeparator}${_innerName(name)}';
    _decompress(path, outPath, kind);
    if (_isTar(outPath)) {
      final input = InputFileStream(outPath);
      try {
        return ArchiveListing(
          ArchiveKind.tar,
          _entries(TarDecoder().decodeStream(input)),
          containerPath: outPath,
        );
      } finally {
        input.closeSync();
      }
    }
    return ArchiveListing(
      kind,
      const [],
      containerPath: path,
      singleFilePath: outPath,
    );
  }

  static bool _isTar(String path) {
    final raf = File(path).openSync();
    try {
      final head = raf.readSync(262);
      return head.length == 262 &&
          String.fromCharCodes(head.sublist(257)) == 'ustar';
    } finally {
      raf.closeSync();
    }
  }

  static void _decompress(String path, String outPath, ArchiveKind kind) {
    if (kind == ArchiveKind.xz) {
      File(
        outPath,
      ).writeAsBytesSync(XZDecoder().decodeBytes(File(path).readAsBytesSync()));
      return;
    }
    final input = InputFileStream(path);
    final output = OutputFileStream(outPath);
    try {
      if (kind == ArchiveKind.gzip) {
        const GZipDecoder().decodeStream(input, output);
      } else {
        BZip2Decoder().decodeStream(input, output);
      }
    } finally {
      input.closeSync();
      output.closeSync();
    }
  }

  static String _innerName(String name) {
    final lower = name.toLowerCase();
    for (final (suffix, replacement) in const [
      ('.tgz', '.tar'),
      ('.tbz2', '.tar'),
      ('.txz', '.tar'),
      ('.gz', ''),
      ('.bz2', ''),
      ('.xz', ''),
    ]) {
      if (lower.endsWith(suffix)) {
        final base = name.substring(0, name.length - suffix.length);
        return base.isEmpty ? 'content' : '$base$replacement';
      }
    }
    return '$name.out';
  }

  static List<ArchiveEntryInfo> _entries(Archive archive) {
    final entries = [
      for (final f in archive.files)
        ArchiveEntryInfo(
          name: f.name,
          size: f.size,
          isDirectory: !f.isFile,
          modified: f.lastModTime > 0 ? f.lastModDateTime : null,
        ),
    ];
    entries.sort((a, b) => a.name.compareTo(b.name));
    return entries;
  }
}
