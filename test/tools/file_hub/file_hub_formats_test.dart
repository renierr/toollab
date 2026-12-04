import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tool_lab/tools/file_hub/formats/archive_reader.dart';
import 'package:tool_lab/tools/file_hub/formats/csv_parser.dart';
import 'package:tool_lab/tools/file_hub/formats/eml/eml_parser.dart';
import 'package:tool_lab/tools/file_hub/formats/eml/mime_codecs.dart';
import 'package:tool_lab/tools/file_hub/formats/gpx_parser.dart';
import 'package:tool_lab/tools/file_hub/formats/ics_parser.dart';
import 'package:tool_lab/tools/file_hub/formats/vcard_parser.dart';
import 'package:tool_lab/tools/file_hub/formats/x509_parser.dart';

List<int> crlf(String s) => latin1.encode(s.replaceAll('\n', '\r\n'));

void main() {
  group('MimeCodecs', () {
    test('decodes encoded words across charsets and joins adjacent ones', () {
      expect(
        MimeCodecs.decodeHeader(
          '=?UTF-8?B?R3LDvMOfZQ==?= =?ISO-8859-1?Q?_aus_K=F6ln?=',
        ),
        'Grüße aus Köln',
      );
    });

    test('quoted-printable honours soft line breaks', () {
      final bytes = MimeCodecs.decodeQuotedPrintable('Gr=C3=BC=\nn =3D ok');
      expect(utf8.decode(bytes), 'Grün = ok');
    });

    test('windows-1252 maps the euro sign', () {
      expect(MimeCodecs.decodeCharset([0x80, 0x31], 'windows-1252'), '€1');
    });
  });

  group('EmlParser', () {
    const eml = '''
From: =?utf-8?Q?J=C3=BCrgen?= <j@example.com>
To: a@example.com
Subject: =?utf-8?B?UmVjaG51bmc=?=
Date: Thu, 3 Dec 2026 10:15:00 +0100
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="outer"

--outer
Content-Type: multipart/alternative; boundary=inner

--inner
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hallo J=C3=BCrgen
--inner
Content-Type: text/html; charset=utf-8

<p>Hallo</p>
--inner--
--outer
Content-Type: application/pdf
Content-Disposition: attachment; filename*=utf-8''Rechnung%20M%C3%A4rz.pdf
Content-Transfer-Encoding: base64

JVBERi0xLjQ=
--outer
Content-Type: message/rfc822

Subject: inner

body
--outer--
''';

    test('reads headers, bodies and attachments', () {
      final msg = EmlParser.parse(crlf(eml));
      expect(msg.from, 'Jürgen <j@example.com>');
      expect(msg.subject, 'Rechnung');
      expect(msg.date, DateTime.utc(2026, 12, 3, 9, 15));
      expect(msg.textBody, 'Hallo Jürgen');
      expect(msg.htmlBody, '<p>Hallo</p>');
      expect(msg.attachments, hasLength(2));
      expect(msg.attachments[0].name, 'Rechnung März.pdf');
      expect(latin1.decode(msg.attachments[0].bytes), startsWith('%PDF'));
      expect(msg.attachments[1].mimeType, 'message/rfc822');
      expect(
        latin1.decode(msg.attachments[1].bytes),
        contains('Subject: inner'),
      );
    });

    test('RFC 2231 continuations join before decoding', () {
      final v = MimeHeaderValue.parse(
        "attachment; filename*0*=utf-8''M%C3%A4r; filename*1*=z.txt",
      );
      expect(v.params['filename'], 'März.txt');
    });

    test('single-part message is the text body', () {
      final msg = EmlParser.parse(crlf('Subject: x\n\nplain body\n'));
      expect(msg.textBody, 'plain body\n');
      expect(msg.attachments, isEmpty);
    });
  });

  test('IcsParser reads events, all-day dates and escapes', () {
    final cal = IcsParser.parse(
      utf8.encode('''
BEGIN:VCALENDAR
METHOD:REQUEST
BEGIN:VEVENT
SUMMARY:Team\\, Sync
DTSTART:20261204T090000Z
DTEND:20261204T100000Z
LOCATION:Raum 1
DESCRIPTION:Zeile 1\\nZeile 2 mit langem Te
 xt
ORGANIZER;CN=Anna:mailto:anna@example.com
BEGIN:VALARM
TRIGGER:-PT15M
END:VALARM
END:VEVENT
BEGIN:VEVENT
SUMMARY:Feiertag
DTSTART;VALUE=DATE:20261225
END:VEVENT
END:VCALENDAR
'''),
    );
    expect(cal.method, 'REQUEST');
    expect(cal.events, hasLength(2));
    final e = cal.events.first;
    expect(e.summary, 'Team, Sync');
    expect(e.start!.value, DateTime.utc(2026, 12, 4, 9));
    expect(e.description, 'Zeile 1\nZeile 2 mit langem Text');
    expect(e.organizer, 'Anna <anna@example.com>');
    expect(cal.events.last.start!.allDay, isTrue);
  });

  test('VCardParser reads 3.0 and 2.1 quoted-printable cards', () {
    final cards = VCardParser.parse(
      utf8.encode('''
BEGIN:VCARD
VERSION:3.0
N:Muster;Max;;Dr.;
TEL;TYPE=CELL:+49 170 1
EMAIL;TYPE=WORK:max@example.com
ADR;TYPE=HOME:;;Hauptstr. 1;Berlin;;10115;DE
ORG:Firma;Abteilung
END:VCARD
BEGIN:VCARD
VERSION:2.1
FN;CHARSET=UTF-8;ENCODING=QUOTED-PRINTABLE:J=C3=BC=
rgen
TEL;HOME:123
END:VCARD
'''),
    );
    expect(cards, hasLength(2));
    expect(cards[0].formattedName, 'Dr. Max Muster');
    expect(cards[0].phones.single.types, contains('cell'));
    expect(cards[0].addresses.single.value, 'Hauptstr. 1, Berlin, 10115, DE');
    expect(cards[0].organization, 'Firma, Abteilung');
    expect(cards[1].formattedName, 'Jürgen');
    expect(cards[1].phones.single.types, contains('home'));
  });

  test('X509Parser reads a PEM certificate', () {
    final bundle = X509Parser.parse(utf8.encode(_pem));
    expect(bundle.errors, isEmpty);
    final cert = bundle.certificates.single;
    expect(cert.commonName, 'hub.test');
    expect(cert.selfSigned, isTrue);
    expect(cert.version, 3);
    expect(cert.isCa, isTrue);
    expect(bundle.otherBlocks.single.label, 'PRIVATE KEY');
    expect(cert.publicKeyAlgorithm, 'EC P-256');
    expect(cert.subjectAltNames, containsAll(['hub.test', 'www.hub.test']));
    expect(cert.notAfter!.isAfter(cert.notBefore!), isTrue);
    expect(cert.sha256Fingerprint.split(':'), hasLength(32));
  });

  test('GpxParser sums distance and elevation', () {
    final doc = GpxParser.parse(
      utf8.encode('''
<gpx xmlns="http://www.topografix.com/GPX/1/1" creator="t">
  <wpt lat="52.5" lon="13.4"><name>Start</name></wpt>
  <trk><name>Run</name><trkseg>
    <trkpt lat="52.5" lon="13.4"><ele>30</ele><time>2026-12-04T08:00:00Z</time></trkpt>
    <trkpt lat="52.51" lon="13.4"><ele>40</ele><time>2026-12-04T08:05:00Z</time></trkpt>
  </trkseg></trk>
</gpx>'''),
    );
    final track = doc.tracks.single;
    expect(track.distanceMeters, closeTo(1112, 5));
    expect(track.elevationChange.$1, 10);
    expect(track.duration, const Duration(minutes: 5));
    expect(doc.waypoints.single.name, 'Start');
  });

  test('CsvParser detects the delimiter and quoted fields', () {
    final table = CsvParser.parse(
      utf8.encode('﻿a;b;c\n1;"x;y";"say ""hi"""\n2;;\n'),
    );
    expect(table.delimiter, ';');
    expect(table.rows, [
      ['a', 'b', 'c'],
      ['1', 'x;y', 'say "hi"'],
      ['2', '', ''],
    ]);
  });

  group('ArchiveReader', () {
    late Directory dir;
    setUp(() => dir = Directory.systemTemp.createTempSync('hub_archive'));
    tearDown(() => dir.deleteSync(recursive: true));

    test('lists and extracts a zip', () async {
      final archive = Archive()
        ..add(ArchiveFile.bytes('docs/a.txt', utf8.encode('hello')));
      final path = '${dir.path}/t.zip';
      File(path).writeAsBytesSync(ZipEncoder().encode(archive));

      final listing = await ArchiveReader.list(
        path: path,
        name: 't.zip',
        kind: ArchiveKind.zip,
        workDir: dir.path,
      );
      final entry = listing.entries.firstWhere((e) => !e.isDirectory);
      expect(entry.name, 'docs/a.txt');

      final out = '${dir.path}/a.txt';
      await ArchiveReader.extract(
        path: listing.containerPath,
        kind: listing.kind,
        entryName: entry.name,
        targetPath: out,
      );
      expect(File(out).readAsStringSync(), 'hello');
    });

    test('unpacks a tgz into a tar listing', () async {
      final tar = TarEncoder().encode(
        Archive()..add(ArchiveFile.bytes('b.txt', utf8.encode('tar'))),
      );
      final path = '${dir.path}/t.tgz';
      File(path).writeAsBytesSync(const GZipEncoder().encode(tar));
      final listing = await ArchiveReader.list(
        path: path,
        name: 't.tgz',
        kind: ArchiveKind.gzip,
        workDir: dir.path,
      );
      expect(listing.kind, ArchiveKind.tar);
      expect(listing.entries.single.name, 'b.txt');
    });

    test('single gz payload is decompressed to a file', () async {
      final path = '${dir.path}/notes.txt.gz';
      File(path).writeAsBytesSync(
        const GZipEncoder().encode(Uint8List.fromList(utf8.encode('plain'))),
      );
      final listing = await ArchiveReader.list(
        path: path,
        name: 'notes.txt.gz',
        kind: ArchiveKind.gzip,
        workDir: dir.path,
      );
      expect(File(listing.singleFilePath!).readAsStringSync(), 'plain');
      expect(listing.singleFilePath, endsWith('notes.txt'));
    });
  });
}

const _pem = '''
-----BEGIN CERTIFICATE-----
MIIBwTCCAWigAwIBAgIUettVxSqGmqTmJZ9vPX22JXHWXsYwCgYIKoZIzj0EAwIw
JTERMA8GA1UEAwwIaHViLnRlc3QxEDAOBgNVBAoMB1Rvb2xMYWIwHhcNMjYxMjA0
MTI0MzIwWhcNMzYxMjAxMTI0MzIwWjAlMREwDwYDVQQDDAhodWIudGVzdDEQMA4G
A1UECgwHVG9vbExhYjBZMBMGByqGSM49AgEGCCqGSM49AwEHA0IABGdVIrCBbF+B
4GtqxaAjiX3jqfitHdwLQ5vjEkxU9T/ui/+kKMnPaRMUnVX2H2uYowWUDCY7zXkQ
wJtV3mxj1POjdjB0MB0GA1UdDgQWBBQgYckWVOU5tPk0yllg5pUB2zvYLzAfBgNV
HSMEGDAWgBQgYckWVOU5tPk0yllg5pUB2zvYLzAPBgNVHRMBAf8EBTADAQH/MCEG
A1UdEQQaMBiCCGh1Yi50ZXN0ggx3d3cuaHViLnRlc3QwCgYIKoZIzj0EAwIDRwAw
RAIgHNvtA4YHMs2QuJDSYCvx2DIRVDzZWYraCz0VW4IfnlsCIFg1GFx9dNFXqFaf
38zM27o9iWM499SBB+LkbjlxICrT
-----END CERTIFICATE-----
-----BEGIN PRIVATE KEY-----
AAAA
-----END PRIVATE KEY-----
''';
