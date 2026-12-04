import 'dart:convert';
import 'dart:typed_data';

import 'mime_codecs.dart';

class MimeHeaderValue {
  final String value;
  final Map<String, String> params;

  const MimeHeaderValue(this.value, this.params);

  /// Parses `value; key=val; key*=utf-8''x; key*0=a; key*1=b`.
  factory MimeHeaderValue.parse(String raw) {
    final segments = _splitParams(raw);
    final value = segments.isEmpty ? '' : segments.first.trim().toLowerCase();
    final plain = <String, String>{};
    final extended = <String, String>{};
    final continued = <String, Map<int, (String, bool)>>{};
    for (final segment in segments.skip(1)) {
      final eq = segment.indexOf('=');
      if (eq <= 0) continue;
      var key = segment.substring(0, eq).trim().toLowerCase();
      var val = segment.substring(eq + 1).trim();
      if (val.length >= 2 && val.startsWith('"') && val.endsWith('"')) {
        val = val.substring(1, val.length - 1).replaceAll(r'\"', '"');
      }
      final cont = RegExp(r'^(.+)\*(\d+)(\*?)$').firstMatch(key);
      if (cont != null) {
        continued.putIfAbsent(cont[1]!, () => {})[int.parse(cont[2]!)] = (
          val,
          cont[3] == '*',
        );
      } else if (key.endsWith('*')) {
        key = key.substring(0, key.length - 1);
        extended[key] = MimeCodecs.decodeExtendedValue(val);
      } else {
        plain[key] = MimeCodecs.decodeHeader(val);
      }
    }
    for (final MapEntry(:key, value: parts) in continued.entries) {
      final ordered = (parts.keys.toList()..sort()).map((i) => parts[i]!);
      final encoded = ordered.any((p) => p.$2);
      final joined = ordered.map((p) => p.$1).join();
      extended[key] = encoded
          ? MimeCodecs.decodeExtendedValue(joined)
          : MimeCodecs.decodeHeader(joined);
    }
    return MimeHeaderValue(value, {...plain, ...extended});
  }

  static List<String> _splitParams(String raw) {
    final out = <String>[];
    final buf = StringBuffer();
    var quoted = false;
    for (var i = 0; i < raw.length; i++) {
      final ch = raw[i];
      if (ch == '"' && (i == 0 || raw[i - 1] != r'\')) quoted = !quoted;
      if (ch == ';' && !quoted) {
        out.add(buf.toString());
        buf.clear();
      } else {
        buf.write(ch);
      }
    }
    out.add(buf.toString());
    return out;
  }
}

class MimePart {
  /// Header names lowercased, values unfolded but not decoded.
  final List<(String, String)> headers;
  final String body;
  final List<MimePart> children;

  MimePart(this.headers, this.body, this.children);

  String? header(String name) {
    for (final (key, value) in headers) {
      if (key == name) return value;
    }
    return null;
  }

  MimeHeaderValue get contentType =>
      MimeHeaderValue.parse(header('content-type') ?? 'text/plain');

  MimeHeaderValue? get disposition {
    final raw = header('content-disposition');
    return raw == null ? null : MimeHeaderValue.parse(raw);
  }

  String get mimeType {
    final type = contentType.value;
    return type.contains('/') ? type : 'text/plain';
  }

  String? get fileName {
    final name = disposition?.params['filename'] ?? contentType.params['name'];
    return (name == null || name.trim().isEmpty) ? null : name.trim();
  }

  Uint8List get decodedBytes {
    final encoding = (header('content-transfer-encoding') ?? '7bit')
        .trim()
        .toLowerCase();
    return switch (encoding) {
      'base64' => MimeCodecs.decodeBase64(body),
      'quoted-printable' => MimeCodecs.decodeQuotedPrintable(body),
      _ => Uint8List.fromList(latin1.encode(body)),
    };
  }

  String get decodedText =>
      MimeCodecs.decodeCharset(decodedBytes, contentType.params['charset']);
}

class EmlAttachment {
  final String name;
  final String mimeType;
  final Uint8List bytes;
  final bool inline;
  final String? contentId;

  const EmlAttachment({
    required this.name,
    required this.mimeType,
    required this.bytes,
    required this.inline,
    this.contentId,
  });
}

class EmlMessage {
  final List<(String, String)> headers;
  final String subject;
  final String from;
  final String to;
  final String cc;
  final String replyTo;
  final String dateRaw;
  final DateTime? date;
  final String? textBody;
  final String? htmlBody;
  final List<EmlAttachment> attachments;

  const EmlMessage({
    required this.headers,
    required this.subject,
    required this.from,
    required this.to,
    required this.cc,
    required this.replyTo,
    required this.dateRaw,
    required this.date,
    required this.textBody,
    required this.htmlBody,
    required this.attachments,
  });
}

class EmlParser {
  EmlParser._();

  static EmlMessage parse(List<int> bytes) {
    // Latin-1 keeps one char per byte, so binary bodies survive the round trip.
    final source = latin1.decode(bytes).replaceAll('\r\n', '\n');
    final root = parsePart(source);

    String? text;
    String? html;
    final attachments = <EmlAttachment>[];
    _collect(root, attachments, (part) {
      final type = part.mimeType;
      if (type == 'text/plain' && text == null) {
        text = part.decodedText;
        return true;
      }
      if (type == 'text/html' && html == null) {
        html = part.decodedText;
        return true;
      }
      return false;
    });

    String decoded(String name) =>
        MimeCodecs.decodeHeader(root.header(name) ?? '').trim();
    final dateRaw = decoded('date');
    return EmlMessage(
      headers: [
        for (final (key, value) in root.headers)
          (key, MimeCodecs.decodeHeader(value)),
      ],
      subject: decoded('subject'),
      from: decoded('from'),
      to: decoded('to'),
      cc: decoded('cc'),
      replyTo: decoded('reply-to'),
      dateRaw: dateRaw,
      date: parseRfc2822Date(dateRaw),
      textBody: text,
      htmlBody: html,
      attachments: attachments,
    );
  }

  static MimePart parsePart(String source) {
    final split = source.indexOf('\n\n');
    final headerBlock = split < 0 ? source : source.substring(0, split);
    final body = split < 0 ? '' : source.substring(split + 2);
    final headers = _parseHeaders(headerBlock);
    final part = MimePart(headers, body, const []);
    final type = part.contentType;
    if (type.value.startsWith('multipart/')) {
      final boundary = type.params['boundary'];
      if (boundary != null && boundary.isNotEmpty) {
        return MimePart(
          headers,
          body,
          _splitMultipart(body, boundary).map(parsePart).toList(),
        );
      }
    }
    return part;
  }

  static List<(String, String)> _parseHeaders(String block) {
    final headers = <(String, String)>[];
    String? name;
    final value = StringBuffer();
    void flush() {
      if (name != null) headers.add((name!, value.toString().trim()));
      name = null;
      value.clear();
    }

    for (final line in block.split('\n')) {
      if (line.isEmpty) continue;
      if ((line.startsWith(' ') || line.startsWith('\t')) && name != null) {
        value.write(' ${line.trim()}');
        continue;
      }
      final colon = line.indexOf(':');
      if (colon <= 0) continue;
      flush();
      name = line.substring(0, colon).trim().toLowerCase();
      value.write(line.substring(colon + 1).trim());
    }
    flush();
    return headers;
  }

  static List<String> _splitMultipart(String body, String boundary) {
    final delimiter = '--$boundary';
    final parts = <String>[];
    final lines = body.split('\n');
    StringBuffer? current;
    for (final line in lines) {
      final trimmed = line.trimRight();
      if (trimmed == '$delimiter--') {
        if (current != null) parts.add(_dropTrailingNewline(current));
        return parts;
      }
      if (trimmed == delimiter) {
        if (current != null) parts.add(_dropTrailingNewline(current));
        current = StringBuffer();
        continue;
      }
      current?.writeln(line);
    }
    if (current != null) parts.add(_dropTrailingNewline(current));
    return parts;
  }

  static String _dropTrailingNewline(StringBuffer buffer) {
    final s = buffer.toString();
    return s.endsWith('\n') ? s.substring(0, s.length - 1) : s;
  }

  /// Walks leaves; [takeBody] claims the first text bodies, everything else
  /// that is not a container becomes an attachment.
  static void _collect(
    MimePart part,
    List<EmlAttachment> attachments,
    bool Function(MimePart) takeBody,
  ) {
    if (part.children.isNotEmpty) {
      for (final child in part.children) {
        _collect(child, attachments, takeBody);
      }
      return;
    }
    final isAttachment =
        part.disposition?.value == 'attachment' || part.fileName != null;
    if (!isAttachment && part.mimeType.startsWith('text/') && takeBody(part)) {
      return;
    }
    if (part.body.trim().isEmpty) return;
    final type = part.mimeType;
    final cid = part.header('content-id')?.replaceAll(RegExp('[<>]'), '');
    attachments.add(
      EmlAttachment(
        name:
            part.fileName ??
            (type == 'message/rfc822'
                ? 'message-${attachments.length + 1}.eml'
                : 'attachment-${attachments.length + 1}'),
        mimeType: type,
        bytes: type == 'message/rfc822' && !_isEncoded(part)
            ? Uint8List.fromList(latin1.encode(part.body))
            : part.decodedBytes,
        inline: part.disposition?.value == 'inline' || cid != null,
        contentId: cid,
      ),
    );
  }

  static bool _isEncoded(MimePart part) {
    final enc = part.header('content-transfer-encoding')?.trim().toLowerCase();
    return enc == 'base64' || enc == 'quoted-printable';
  }

  static const _months = {
    'jan': 1, 'feb': 2, 'mar': 3, 'apr': 4, 'may': 5, 'jun': 6, //
    'jul': 7, 'aug': 8, 'sep': 9, 'oct': 10, 'nov': 11, 'dec': 12,
  };

  static final RegExp _dateRe = RegExp(
    r'(\d{1,2})\s+([A-Za-z]{3})\s+(\d{2,4})\s+(\d{1,2}):(\d{2})(?::(\d{2}))?\s*([+-]\d{4}|[A-Za-z]+)?',
  );

  /// Returns UTC; `null` when the header does not follow RFC 2822.
  static DateTime? parseRfc2822Date(String raw) {
    final m = _dateRe.firstMatch(raw);
    if (m == null) return null;
    final month = _months[m[2]!.toLowerCase()];
    if (month == null) return null;
    var year = int.parse(m[3]!);
    if (year < 100) year += year < 50 ? 2000 : 1900;
    final local = DateTime.utc(
      year,
      month,
      int.parse(m[1]!),
      int.parse(m[4]!),
      int.parse(m[5]!),
      int.parse(m[6] ?? '0'),
    );
    final zone = m[7];
    var offsetMinutes = 0;
    if (zone != null && (zone.startsWith('+') || zone.startsWith('-'))) {
      final sign = zone.startsWith('-') ? -1 : 1;
      offsetMinutes =
          sign *
          (int.parse(zone.substring(1, 3)) * 60 + int.parse(zone.substring(3)));
    }
    return local.subtract(Duration(minutes: offsetMinutes));
  }
}
