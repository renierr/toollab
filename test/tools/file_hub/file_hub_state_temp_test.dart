@Timeout(Duration(minutes: 1))
library;

import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tool_lab/core/shared_file.dart';
import 'package:tool_lab/helpers/temp_file_manager.dart';
import 'package:tool_lab/tools/file_hub/file_hub_state.dart';
import 'package:tool_lab/tools/file_hub/hub_entry.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('plugins.flutter.io/path_provider');
  late Directory work;
  late FileHubState state;

  setUp(() async {
    work = await Directory.systemTemp.createTemp('file_hub_state');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          return call.method == 'getTemporaryDirectory' ? work.path : null;
        });
    state = FileHubState();
  });

  tearDown(() async {
    await TempFileManager.cleanSession();
    await work.delete(recursive: true);
  });

  Future<HubEntry> addMail() async {
    final file = File('${work.path}/mail.eml')..writeAsStringSync('mail');
    final added = await state.addFiles([
      SharedFile(path: file.path, name: 'mail.eml', mimeType: 'message/rfc822'),
    ]);
    return added.single;
  }

  Future<Directory> hubArea() async =>
      Directory('${(await TempFileManager.sessionDir).path}/file_hub');

  test('an attachment opened twice is written once', () async {
    final mail = await addMail();
    final bytes = Uint8List.fromList([1, 2, 3]);
    final first = await state.addBytes('a.bin', bytes, parent: mail);
    final second = await state.addBytes('a.bin', bytes, parent: mail);

    expect(second, same(first));
    expect((await hubArea()).listSync(), hasLength(1));
  });

  test('removing an entry deletes only the copies nobody else uses', () async {
    final archive = await addMail();
    final work = await state.reserveWorkDir(archive);
    final inner = File('${work.path}/inner.txt')..writeAsStringSync('x');
    final child = await state.addLocalFile(
      inner.path,
      'inner.txt',
      parent: archive,
      ownedDir: work.dir,
    );

    await state.remove(archive);
    expect(inner.existsSync(), isTrue, reason: 'child still uses the dir');

    await state.remove(child);
    expect(inner.existsSync(), isFalse);
  });

  test('a new work dir replaces the previous one', () async {
    final archive = await addMail();
    final first = await state.reserveWorkDir(archive);
    final second = await state.reserveWorkDir(archive);

    expect(Directory(first.path).existsSync(), isFalse);
    expect(Directory(second.path).existsSync(), isTrue);
  });

  test('release deletes every hub copy but not the original', () async {
    final mail = await addMail();
    await state.addBytes('a.bin', Uint8List(4), parent: mail);

    await state.release();

    expect((await hubArea()).existsSync(), isFalse);
    expect(File(mail.source.path).existsSync(), isTrue);
    expect(state.isEmpty, isTrue);
  });
}
