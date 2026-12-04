import 'dart:convert';

import 'eml/mime_codecs.dart';

/// One `NAME;PARAM=a,b:value` line of an iCalendar or vCard file.
class ContentLine {
  final String name;
  final Map<String, List<String>> params;
  final String rawValue;

  const ContentLine(this.name, this.params, this.rawValue);

  String? param(String key) => params[key]?.firstOrNull;

  /// [types] also collects vCard 2.1 bare params (`TEL;CELL:`).
  List<String> get types => [
    ...?params['TYPE'],
    ...?params[''],
  ].expand((t) => t.split(',')).map((t) => t.toLowerCase()).toList();

  /// Value with quoted-printable, charset and text escapes resolved.
  String get text {
    var value = rawValue;
    final encoding = param('ENCODING')?.toUpperCase();
    if (encoding == 'QUOTED-PRINTABLE') {
      value = MimeCodecs.decodeCharset(
        MimeCodecs.decodeQuotedPrintable(value),
        param('CHARSET') ?? 'utf-8',
      );
    }
    return unescape(value);
  }

  /// `;`-separated structured value (vCard `N`, `ADR`).
  List<String> get components => _splitUnescaped(';');

  static String unescape(String value) => value.replaceAllMapped(
    RegExp(r'\\([nN\\;,])'),
    (m) => switch (m[1]) {
      'n' || 'N' => '\n',
      final other => other!,
    },
  );

  List<String> _splitUnescaped(String sep) {
    var value = rawValue;
    if (param('ENCODING')?.toUpperCase() == 'QUOTED-PRINTABLE') {
      value = MimeCodecs.decodeCharset(
        MimeCodecs.decodeQuotedPrintable(value),
        param('CHARSET') ?? 'utf-8',
      );
    }
    final out = <String>[];
    final buf = StringBuffer();
    for (var i = 0; i < value.length; i++) {
      final ch = value[i];
      if (ch == r'\' && i + 1 < value.length) {
        buf.write('$ch${value[i + 1]}');
        i++;
      } else if (ch == sep) {
        out.add(unescape(buf.toString()));
        buf.clear();
      } else {
        buf.write(ch);
      }
    }
    out.add(unescape(buf.toString()));
    return out;
  }
}

class ContentLineReader {
  ContentLineReader._();

  static List<ContentLine> read(List<int> bytes) {
    final text = utf8.decode(bytes, allowMalformed: true);
    final physical = text.replaceAll('\r\n', '\n').replaceAll('\r', '\n');
    final logical = <String>[];
    for (final line in physical.split('\n')) {
      if ((line.startsWith(' ') || line.startsWith('\t')) &&
          logical.isNotEmpty) {
        logical[logical.length - 1] += line.substring(1);
      } else if (logical.isNotEmpty &&
          logical.last.endsWith('=') &&
          logical.last.toUpperCase().contains('QUOTED-PRINTABLE')) {
        // vCard 2.1 soft line break.
        final last = logical.last;
        logical[logical.length - 1] =
            '${last.substring(0, last.length - 1)}$line';
      } else if (line.isNotEmpty) {
        logical.add(line);
      }
    }
    return logical.map(_parse).nonNulls.toList();
  }

  static ContentLine? _parse(String line) {
    var quoted = false;
    var colon = -1;
    for (var i = 0; i < line.length; i++) {
      if (line[i] == '"') quoted = !quoted;
      if (line[i] == ':' && !quoted) {
        colon = i;
        break;
      }
    }
    if (colon <= 0) return null;
    final head = line.substring(0, colon).split(';');
    var name = head.first.toUpperCase();
    final groupDot = name.indexOf('.');
    if (groupDot >= 0) name = name.substring(groupDot + 1);
    final params = <String, List<String>>{};
    for (final p in head.skip(1)) {
      final eq = p.indexOf('=');
      final key = eq < 0 ? '' : p.substring(0, eq).toUpperCase();
      final value = (eq < 0 ? p : p.substring(eq + 1)).replaceAll('"', '');
      params.putIfAbsent(key, () => []).add(value);
    }
    return ContentLine(name, params, line.substring(colon + 1));
  }
}
