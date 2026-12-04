@Timeout(Duration(minutes: 1))
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:tool_lab/core/shared_file.dart';
import 'package:tool_lab/tools/file_hub/config.dart';
import 'package:tool_lab/tools/file_hub/hub_entry.dart';
import 'package:tool_lab/tools/file_hub/hub_handlers.dart';
import 'package:tool_lab/tools/hex_editor/config.dart';
import 'package:tool_lab/tools/pdf_viewer/config.dart';
import 'package:tool_lab/tools/text_editor/config.dart';

HubEntry _entry(String name, String mime, {List<int>? head, String? sniffed}) {
  final entry = HubEntry(
    id: 1,
    source: SharedFile(path: '/tmp/$name', name: name, mimeType: mime),
  )..probed = true;
  if (head != null) entry.head = Uint8List.fromList(head);
  entry.sniffedMime = sniffed;
  return entry;
}

List<String> _ids(HubEntry e) =>
    HubHandlers.forEntry(e).map((h) => h.id).toList();

void main() {
  group('HubEntry', () {
    test('content signature overrides a wrong name', () {
      final e = _entry('photo.pdf', 'application/pdf', sniffed: 'image/png');
      expect(e.mimeMismatch, isTrue);
      expect(e.effectiveMime, 'image/png');
    });

    test('office files are zip by signature but keep their type', () {
      const docx =
          'application/vnd.openxmlformats-officedocument.wordprocessingml.document';
      final e = _entry('a.docx', docx, sniffed: 'application/zip');
      expect(e.mimeMismatch, isFalse);
      expect(e.effectiveMime, docx);
    });

    test('text detection tolerates a cut multi-byte sequence', () {
      final bytes = utf8.encode('Grüße');
      final e = _entry(
        'x',
        'application/octet-stream',
        head: bytes.sublist(0, bytes.length - 1),
      );
      expect(e.looksLikeText, isTrue);
      expect(
        _entry(
          'y',
          'application/octet-stream',
          head: [0x41, 0x00],
        ).looksLikeText,
        isFalse,
      );
    });
  });

  group('HubHandlers', () {
    test('own viewer first, the hub never offers itself, catch-all last', () {
      final handlers = HubHandlers.forEntry(
        _entry('mail.eml', 'message/rfc822'),
      );
      final ids = handlers.map((h) => h.id).toList();
      expect(ids.first, 'viewer:email');
      expect(ids, isNot(contains('tool:${FileHubTool.config.id}')));
      expect(ids, contains('tool:${HexEditorTool.config.id}'));
      final catchAll = handlers.map((h) => h is HubToolHandler && h.catchAll);
      expect(catchAll.skipWhile((c) => !c).every((c) => c), isTrue);
    });

    test('known types go to their tool', () {
      final ids = _ids(_entry('a.pdf', 'application/pdf'));
      expect(ids.first, 'tool:${PdfViewerTool.config.id}');
    });

    test('unknown text gets the text editor', () {
      final ids = _ids(
        _entry(
          'notes.xyz',
          'application/octet-stream',
          head: utf8.encode('hi'),
        ),
      );
      expect(ids, contains('tool:${TextEditorTool.config.id}'));
    });

    test('archives by name and by signature', () {
      expect(
        _ids(_entry('a.tgz', 'application/gzip')),
        contains('viewer:archive'),
      );
      expect(
        _ids(
          _entry(
            'blob',
            'application/octet-stream',
            sniffed: 'application/zip',
          ),
        ),
        contains('viewer:archive'),
      );
    });
  });

  test(
    'Android share target and launcher use the isolated File Hub activity',
    () {
      const package = 'de.renier.tool_lab';
      final manifest = File(
        'android/app/src/main/AndroidManifest.xml',
      ).readAsStringSync();
      String element(String tag, String name) => RegExp(
        '<$tag\\s+android:name="${RegExp.escape(name)}"[\\s\\S]*?</$tag>',
      ).firstMatch(manifest)!.group(0)!;

      final tool = FileHubTool.config;
      expect(tool.androidProcessIsolated, isTrue);
      const activityName = '$package.FileHubActivity';
      final activity = element('activity', activityName);
      expect(activity, contains('android:process=":file_hub"'));
      expect(activity, contains('android:exported="true"'));
      expect(activity, contains('android.intent.action.SEND_MULTIPLE'));
      expect(activity, contains('android.intent.action.VIEW'));
      final alias = element('activity-alias', '$package.FileHubAlias');
      expect(alias, contains('android:targetActivity="$activityName"'));
      expect(alias, contains('android:icon="@mipmap/ic_launcher_file_hub"'));

      expect(
        File('assets/logo/standalone/${tool.id}.png').existsSync(),
        isTrue,
      );
      for (final d in ['mdpi', 'hdpi', 'xhdpi', 'xxhdpi', 'xxxhdpi']) {
        expect(
          File(
            'android/app/src/main/res/mipmap-$d/ic_launcher_file_hub.png',
          ).existsSync(),
          isTrue,
        );
      }
      const kotlin = 'android/app/src/main/kotlin/de/renier/tool_lab';
      final main = File('$kotlin/MainActivity.kt').readAsStringSync();
      expect(
        main,
        contains(
          'class FileHubActivity : MainActivity(), StreamingShareTarget',
        ),
      );
      expect(main, contains('shareRoute = "${tool.route}"'));
      expect(
        File('$kotlin/ShortcutHelper.kt').readAsStringSync(),
        contains('"${tool.id}"'),
      );
    },
  );
}
