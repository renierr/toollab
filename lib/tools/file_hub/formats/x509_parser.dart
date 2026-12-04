import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

import 'eml/mime_codecs.dart';

class Asn1Node {
  final int tag;
  final Uint8List content;

  const Asn1Node(this.tag, this.content);

  bool get constructed => tag & 0x20 != 0;
  int get contextNumber => tag & 0x1F;
  bool get isContext => tag & 0xC0 == 0x80;

  List<Asn1Node> get children => Asn1Reader.readAll(content);
}

class Asn1Reader {
  Asn1Reader._();

  static List<Asn1Node> readAll(Uint8List data) {
    final nodes = <Asn1Node>[];
    var offset = 0;
    while (offset < data.length) {
      final (node, next) = read(data, offset);
      nodes.add(node);
      offset = next;
    }
    return nodes;
  }

  static (Asn1Node, int) read(Uint8List data, int offset) {
    if (offset + 2 > data.length) {
      throw const FormatException('ASN.1 truncated');
    }
    final tag = data[offset];
    var pos = offset + 1;
    var length = data[pos++];
    if (length & 0x80 != 0) {
      final count = length & 0x7F;
      if (count == 0 || count > 4) {
        throw const FormatException('ASN.1 length unsupported');
      }
      length = 0;
      for (var i = 0; i < count; i++) {
        length = (length << 8) | data[pos++];
      }
    }
    if (pos + length > data.length) {
      throw const FormatException('ASN.1 length out of range');
    }
    return (
      Asn1Node(tag, Uint8List.sublistView(data, pos, pos + length)),
      pos + length,
    );
  }

  static String oid(Uint8List bytes) {
    if (bytes.isEmpty) return '';
    final parts = <int>[bytes[0] ~/ 40, bytes[0] % 40];
    var value = 0;
    for (final b in bytes.skip(1)) {
      value = (value << 7) | (b & 0x7F);
      if (b & 0x80 == 0) {
        parts.add(value);
        value = 0;
      }
    }
    return parts.join('.');
  }

  static String string(Asn1Node node) => switch (node.tag) {
    0x1E => String.fromCharCodes([
      for (var i = 0; i + 1 < node.content.length; i += 2)
        (node.content[i] << 8) | node.content[i + 1],
    ]),
    0x0C => utf8.decode(node.content, allowMalformed: true),
    _ => latin1.decode(node.content),
  };

  static DateTime? time(Asn1Node node) {
    final s = latin1.decode(node.content);
    final m = RegExp(
      r'^(\d{2,4})(\d{2})(\d{2})(\d{2})(\d{2})(\d{2})?',
    ).firstMatch(s);
    if (m == null) return null;
    var year = int.parse(m[1]!);
    if (node.tag == 0x17) year += year < 50 ? 2000 : 1900;
    return DateTime.utc(
      year,
      int.parse(m[2]!),
      int.parse(m[3]!),
      int.parse(m[4]!),
      int.parse(m[5]!),
      int.parse(m[6] ?? '0'),
    );
  }
}

class X509Certificate {
  final int version;
  final String serialHex;
  final List<(String, String)> subject;
  final List<(String, String)> issuer;
  final DateTime? notBefore;
  final DateTime? notAfter;
  final String signatureAlgorithm;
  final String publicKeyAlgorithm;
  final int? publicKeyBits;
  final List<String> subjectAltNames;
  final bool? isCa;
  final String sha256Fingerprint;
  final String sha1Fingerprint;

  const X509Certificate({
    required this.version,
    required this.serialHex,
    required this.subject,
    required this.issuer,
    required this.notBefore,
    required this.notAfter,
    required this.signatureAlgorithm,
    required this.publicKeyAlgorithm,
    required this.publicKeyBits,
    required this.subjectAltNames,
    required this.isCa,
    required this.sha256Fingerprint,
    required this.sha1Fingerprint,
  });

  String get commonName =>
      subject.where((a) => a.$1 == 'CN').map((a) => a.$2).firstOrNull ??
      subject.map((a) => a.$2).firstOrNull ??
      '';

  bool get selfSigned => _same(subject, issuer);

  static bool _same(List<(String, String)> a, List<(String, String)> b) =>
      a.length == b.length &&
      Iterable.generate(a.length).every((i) => a[i] == b[i]);
}

/// A PEM block that is not a certificate (key, CSR, ...): named, never decoded.
class PemBlock {
  final String label;
  final int byteLength;

  const PemBlock(this.label, this.byteLength);
}

class X509Bundle {
  final List<X509Certificate> certificates;
  final List<PemBlock> otherBlocks;
  final List<String> errors;

  const X509Bundle(this.certificates, this.otherBlocks, this.errors);
}

class X509Parser {
  X509Parser._();

  static const Map<String, String> _oidNames = {
    '2.5.4.3': 'CN',
    '2.5.4.6': 'C',
    '2.5.4.7': 'L',
    '2.5.4.8': 'ST',
    '2.5.4.10': 'O',
    '2.5.4.11': 'OU',
    '2.5.4.5': 'serialNumber',
    '1.2.840.113549.1.9.1': 'E',
    '1.2.840.113549.1.1.1': 'RSA',
    '1.2.840.113549.1.1.5': 'SHA1withRSA',
    '1.2.840.113549.1.1.11': 'SHA256withRSA',
    '1.2.840.113549.1.1.12': 'SHA384withRSA',
    '1.2.840.113549.1.1.13': 'SHA512withRSA',
    '1.2.840.113549.1.1.10': 'RSASSA-PSS',
    '1.2.840.10045.2.1': 'EC',
    '1.2.840.10045.4.3.2': 'SHA256withECDSA',
    '1.2.840.10045.4.3.3': 'SHA384withECDSA',
    '1.2.840.10045.4.3.4': 'SHA512withECDSA',
    '1.3.101.112': 'Ed25519',
    '1.3.101.113': 'Ed448',
    '1.2.840.10045.3.1.7': 'P-256',
    '1.3.132.0.34': 'P-384',
    '1.3.132.0.35': 'P-521',
  };

  static const Map<String, int> _curveBits = {
    '1.2.840.10045.3.1.7': 256,
    '1.3.132.0.34': 384,
    '1.3.132.0.35': 521,
  };

  static String _name(String oid) => _oidNames[oid] ?? oid;

  static X509Bundle parse(List<int> bytes) {
    final data = Uint8List.fromList(bytes);
    final text = latin1.decode(data);
    final certs = <X509Certificate>[];
    final others = <PemBlock>[];
    final errors = <String>[];
    final blocks = RegExp(
      r'-----BEGIN ([A-Z0-9 ]+)-----([\s\S]*?)-----END \1-----',
    ).allMatches(text).toList();
    if (blocks.isEmpty) {
      try {
        certs.add(parseDer(data));
      } catch (e) {
        errors.add('$e');
      }
      return X509Bundle(certs, others, errors);
    }
    for (final block in blocks) {
      final label = block[1]!;
      final der = MimeCodecs.decodeBase64(block[2]!);
      if (label == 'CERTIFICATE' || label == 'TRUSTED CERTIFICATE') {
        try {
          certs.add(parseDer(der));
        } catch (e) {
          errors.add('$e');
        }
      } else {
        others.add(PemBlock(label, der.length));
      }
    }
    return X509Bundle(certs, others, errors);
  }

  static X509Certificate parseDer(Uint8List der) {
    final (cert, _) = Asn1Reader.read(der, 0);
    final top = cert.children;
    final tbs = top[0].children;
    var i = 0;
    var version = 1;
    if (tbs[i].isContext && tbs[i].contextNumber == 0) {
      final v = tbs[i].children.first.content;
      version = (v.isEmpty ? 0 : v.last) + 1;
      i++;
    }
    final serial = tbs[i++].content;
    i++; // inner signature algorithm, repeated outside the TBS
    final issuer = _rdn(tbs[i++]);
    final validity = tbs[i++].children;
    final subject = _rdn(tbs[i++]);
    final spki = tbs[i++].children;

    final keyAlg = spki[0].children;
    final keyAlgOid = Asn1Reader.oid(keyAlg[0].content);
    int? keyBits;
    var keyAlgName = _name(keyAlgOid);
    if (keyAlgOid == '1.2.840.113549.1.1.1') {
      // BIT STRING -> SEQUENCE { modulus, exponent }
      final keyBytes = Uint8List.sublistView(spki[1].content, 1);
      final modulus = Asn1Reader.readAll(keyBytes).first.children.first.content;
      final significant = modulus.skipWhile((b) => b == 0).length;
      keyBits = significant * 8;
    } else if (keyAlgOid == '1.2.840.10045.2.1' && keyAlg.length > 1) {
      final curve = Asn1Reader.oid(keyAlg[1].content);
      keyBits = _curveBits[curve];
      keyAlgName = 'EC ${_name(curve)}';
    }

    final sans = <String>[];
    bool? isCa;
    for (final node in tbs.skip(i)) {
      if (!(node.isContext && node.contextNumber == 3)) continue;
      for (final ext in node.children.first.children) {
        final parts = ext.children;
        final oid = Asn1Reader.oid(parts.first.content);
        final value = parts.last.content;
        try {
          if (oid == '2.5.29.17') {
            for (final name in Asn1Reader.readAll(value).first.children) {
              if (name.contextNumber == 2 || name.contextNumber == 1) {
                sans.add(latin1.decode(name.content));
              } else if (name.contextNumber == 7) {
                sans.add(_ip(name.content));
              }
            }
          } else if (oid == '2.5.29.19') {
            final seq = Asn1Reader.readAll(value).first.children;
            isCa = seq.isNotEmpty && seq.first.tag == 0x01
                ? seq.first.content.firstOrNull == 0xFF
                : false;
          }
        } on FormatException {
          // Malformed extension: skip it, keep the rest of the certificate.
        }
      }
    }

    return X509Certificate(
      version: version,
      serialHex: _hex(serial.skipWhile((b) => b == 0).toList(), ':'),
      subject: subject,
      issuer: issuer,
      notBefore: Asn1Reader.time(validity[0]),
      notAfter: Asn1Reader.time(validity[1]),
      signatureAlgorithm: _name(Asn1Reader.oid(top[1].children.first.content)),
      publicKeyAlgorithm: keyAlgName,
      publicKeyBits: keyBits,
      subjectAltNames: sans,
      isCa: isCa,
      sha256Fingerprint: _hex(sha256.convert(der).bytes, ':'),
      sha1Fingerprint: _hex(sha1.convert(der).bytes, ':'),
    );
  }

  static List<(String, String)> _rdn(Asn1Node name) => [
    for (final set in name.children)
      for (final attr in set.children)
        (
          _name(Asn1Reader.oid(attr.children[0].content)),
          Asn1Reader.string(attr.children[1]),
        ),
  ];

  static String _ip(Uint8List b) => b.length == 4
      ? b.join('.')
      : [
          for (var i = 0; i + 1 < b.length; i += 2)
            ((b[i] << 8) | b[i + 1]).toRadixString(16),
        ].join(':');

  static String _hex(List<int> bytes, String sep) => bytes
      .map((b) => b.toRadixString(16).padLeft(2, '0').toUpperCase())
      .join(sep);
}
