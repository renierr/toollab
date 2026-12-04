import 'dart:convert';
import 'dart:typed_data';

class MimeCodecs {
  MimeCodecs._();

  static const Map<int, int> _cp1252High = {
    0x80: 0x20AC, 0x82: 0x201A, 0x83: 0x0192, 0x84: 0x201E, 0x85: 0x2026, //
    0x86: 0x2020, 0x87: 0x2021, 0x88: 0x02C6, 0x89: 0x2030, 0x8A: 0x0160,
    0x8B: 0x2039, 0x8C: 0x0152, 0x8E: 0x017D, 0x91: 0x2018, 0x92: 0x2019,
    0x93: 0x201C, 0x94: 0x201D, 0x95: 0x2022, 0x96: 0x2013, 0x97: 0x2014,
    0x98: 0x02DC, 0x99: 0x2122, 0x9A: 0x0161, 0x9B: 0x203A, 0x9C: 0x0153,
    0x9E: 0x017E, 0x9F: 0x0178,
  };

  static const Map<int, int> _latin9 = {
    0xA4: 0x20AC, 0xA6: 0x0160, 0xA8: 0x0161, 0xB4: 0x017D, 0xB8: 0x017E, //
    0xBC: 0x0152, 0xBD: 0x0153, 0xBE: 0x0178,
  };

  /// Decodes [bytes] in [charset]; unknown charsets try UTF-8, then Latin-1.
  static String decodeCharset(List<int> bytes, String? charset) {
    final cs = (charset ?? '').trim().toLowerCase().replaceAll('"', '');
    switch (cs) {
      case 'utf-8':
      case 'utf8':
        return utf8.decode(bytes, allowMalformed: true);
      case 'us-ascii':
      case 'ascii':
      case 'iso-8859-1':
      case 'latin1':
      case 'latin-1':
      case 'l1':
        return latin1.decode(bytes);
      case 'windows-1252':
      case 'cp1252':
        return String.fromCharCodes(bytes.map((b) => _cp1252High[b] ?? b));
      case 'iso-8859-15':
      case 'latin-9':
        return String.fromCharCodes(bytes.map((b) => _latin9[b] ?? b));
    }
    try {
      return utf8.decode(bytes);
    } on FormatException {
      return String.fromCharCodes(bytes.map((b) => _cp1252High[b] ?? b));
    }
  }

  static Uint8List decodeBase64(String input) {
    final cleaned = input.replaceAll(RegExp(r'[^A-Za-z0-9+/]'), '');
    final rem = cleaned.length % 4;
    // A dangling single char carries no full byte; drop it instead of failing.
    final usable = rem == 1
        ? cleaned.substring(0, cleaned.length - 1)
        : cleaned;
    final padded = usable.padRight(
      usable.length + (4 - usable.length % 4) % 4,
      '=',
    );
    try {
      return base64.decode(padded);
    } on FormatException {
      return Uint8List(0);
    }
  }

  /// [underscoreIsSpace] is the RFC 2047 "Q" variant used in headers.
  static Uint8List decodeQuotedPrintable(
    String input, {
    bool underscoreIsSpace = false,
  }) {
    final out = BytesBuilder(copy: false);
    final src = input.replaceAll('\r\n', '\n');
    var i = 0;
    while (i < src.length) {
      final c = src.codeUnitAt(i);
      if (c == 0x3D) {
        if (i + 1 < src.length && src[i + 1] == '\n') {
          i += 2;
          continue;
        }
        if (i + 2 < src.length) {
          final hex = int.tryParse(src.substring(i + 1, i + 3), radix: 16);
          if (hex != null) {
            out.addByte(hex);
            i += 3;
            continue;
          }
        }
        out.addByte(c);
        i++;
      } else if (underscoreIsSpace && c == 0x5F) {
        out.addByte(0x20);
        i++;
      } else {
        out.addByte(c & 0xFF);
        i++;
      }
    }
    return out.takeBytes();
  }

  static final RegExp _encodedWord = RegExp(
    r'=\?([^?\s]+)\?([bBqQ])\?([^?\s]*)\?=',
  );
  static final RegExp _gapBetweenWords = RegExp(r'(\?=)\s+(=\?)');

  /// Decodes RFC 2047 encoded words; raw 8-bit header bytes (read as Latin-1)
  /// are re-read as UTF-8 when they form valid UTF-8.
  static String decodeHeader(String raw) {
    var value = raw;
    if (value.codeUnits.any((c) => c > 0x7F && c <= 0xFF)) {
      try {
        value = utf8.decode(latin1.encode(value));
      } on FormatException {
        // stays Latin-1
      }
    }
    if (!value.contains('=?')) return value;
    value = value.replaceAllMapped(_gapBetweenWords, (m) => '${m[1]}${m[2]}');
    return value.replaceAllMapped(_encodedWord, (m) {
      final charset = m[1]!.split('*').first;
      final text = m[3]!;
      final bytes = m[2]!.toLowerCase() == 'b'
          ? decodeBase64(text)
          : decodeQuotedPrintable(text, underscoreIsSpace: true);
      return decodeCharset(bytes, charset);
    });
  }

  /// RFC 2231 extended value: `charset'lang'percent-encoded`.
  static String decodeExtendedValue(String value, {String? charset}) {
    var cs = charset;
    var text = value;
    final parts = value.split("'");
    if (charset == null && parts.length >= 3) {
      cs = parts[0];
      text = parts.sublist(2).join("'");
    }
    final bytes = <int>[];
    for (var i = 0; i < text.length; i++) {
      if (text[i] == '%' && i + 2 < text.length) {
        final hex = int.tryParse(text.substring(i + 1, i + 3), radix: 16);
        if (hex != null) {
          bytes.add(hex);
          i += 2;
          continue;
        }
      }
      bytes.add(text.codeUnitAt(i) & 0xFF);
    }
    return decodeCharset(bytes, cs);
  }
}
