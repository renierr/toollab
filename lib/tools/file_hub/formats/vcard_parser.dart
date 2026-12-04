import 'dart:typed_data';

import 'content_lines.dart';
import 'eml/mime_codecs.dart';

class VCardValue {
  final String value;
  final List<String> types;

  const VCardValue(this.value, this.types);
}

class VCard {
  final String formattedName;
  final String organization;
  final String title;
  final List<VCardValue> phones;
  final List<VCardValue> emails;
  final List<VCardValue> addresses;
  final List<String> urls;
  final String birthday;
  final String note;
  final Uint8List? photo;

  const VCard({
    required this.formattedName,
    required this.organization,
    required this.title,
    required this.phones,
    required this.emails,
    required this.addresses,
    required this.urls,
    required this.birthday,
    required this.note,
    required this.photo,
  });
}

class VCardParser {
  VCardParser._();

  static List<VCard> parse(List<int> bytes) {
    final cards = <VCard>[];
    List<ContentLine>? current;
    for (final line in ContentLineReader.read(bytes)) {
      final value = line.rawValue.trim().toUpperCase();
      if (line.name == 'BEGIN' && value == 'VCARD') {
        current = [];
      } else if (line.name == 'END' && value == 'VCARD') {
        if (current != null) cards.add(_build(current));
        current = null;
      } else {
        current?.add(line);
      }
    }
    return cards;
  }

  static VCard _build(List<ContentLine> props) {
    Iterable<ContentLine> all(String name) =>
        props.where((p) => p.name == name);
    String text(String name) => all(name).firstOrNull?.text.trim() ?? '';
    List<VCardValue> values(String name) =>
        all(name).map((p) => VCardValue(p.text.trim(), p.types)).toList();

    var fn = text('FN');
    if (fn.isEmpty) {
      final n = all('N').firstOrNull?.components ?? const [];
      // N is family;given;additional;prefix;suffix.
      fn = [
        if (n.length > 3) n[3],
        if (n.length > 1) n[1],
        if (n.length > 2) n[2],
        if (n.isNotEmpty) n[0],
        if (n.length > 4) n[4],
      ].where((s) => s.trim().isNotEmpty).join(' ');
    }

    return VCard(
      formattedName: fn,
      organization: (all('ORG').firstOrNull?.components ?? const [])
          .where((s) => s.trim().isNotEmpty)
          .join(', '),
      title: text('TITLE'),
      phones: values('TEL'),
      emails: values('EMAIL'),
      addresses: all('ADR')
          .map(
            (p) => VCardValue(
              p.components
                  .map((s) => s.trim())
                  .where((s) => s.isNotEmpty)
                  .join(', '),
              p.types,
            ),
          )
          .toList(),
      urls: all('URL').map((p) => p.text.trim()).toList(),
      birthday: text('BDAY'),
      note: text('NOTE'),
      photo: _photo(all('PHOTO').firstOrNull),
    );
  }

  static Uint8List? _photo(ContentLine? line) {
    if (line == null) return null;
    final raw = line.rawValue.trim();
    final dataUri = RegExp(r'^data:[^;,]*;base64,(.*)$').firstMatch(raw);
    final encoding = line.param('ENCODING')?.toUpperCase();
    final String? payload = dataUri != null
        ? dataUri[1]
        : (encoding == 'B' || encoding == 'BASE64')
        ? raw
        : null;
    if (payload == null) return null;
    final bytes = MimeCodecs.decodeBase64(payload);
    return bytes.isEmpty ? null : bytes;
  }
}
