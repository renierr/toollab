import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/core/tool_model.dart';
import 'package:tool_lab/helpers/temp_file_manager.dart';
import 'package:tool_lab/services/sharing_service.dart';

ToolModel _tool({bool descriptors = false, bool streams = false}) => ToolModel(
  id: 'test-tool',
  name: 'Test',
  description: '',
  icon: Icons.abc,
  route: '/test-tool',
  accentColor: Colors.grey,
  sectionId: 'utilities',
  readsDescriptorPaths: descriptors,
  acceptsContentUris: streams,
);

SharedData _stream() => SharedData.single(
  SharedFile(
    path: '',
    name: 'doc.pdf',
    mimeType: 'application/pdf',
    contentUri: 'content://provider/doc',
  ),
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  const sharing = MethodChannel('de.renier.tool_lab/sharing');
  const pathProvider = MethodChannel('plugins.flutter.io/path_provider');
  late Directory work;
  late List<String> calls;
  late bool pipeOnly;

  setUp(() async {
    work = await Directory.systemTemp.createTemp('sharing_resolve');
    calls = [];
    pipeOnly = false;
    messenger.setMockMethodCallHandler(pathProvider, (call) async {
      return call.method == 'getTemporaryDirectory' ? work.path : null;
    });
    messenger.setMockMethodCallHandler(sharing, (call) async {
      calls.add(call.method);
      final args = call.arguments as Map;
      return switch (call.method) {
        'openDescriptor' =>
          pipeOnly ? null : {'fd': 42, 'path': '/proc/self/fd/42'},
        'materialize' => '${args['targetDir']}/${args['name']}',
        _ => true,
      };
    });
  });

  tearDown(() async {
    messenger.setMockMethodCallHandler(sharing, null);
    await TempFileManager.cleanSession();
    await work.delete(recursive: true);
  });

  test('a path-reading tool gets a descriptor, closed on release', () async {
    final tool = _tool(descriptors: true);
    final file = (await SharingService.instance.resolveFor(
      tool,
      _stream(),
    )).firstFile!;

    expect(file.path, '/proc/self/fd/42');
    expect(file.isDescriptor, isTrue);
    expect(file.name, 'doc.pdf');
    expect(file.externalPath, 'content://provider/doc');
    expect(calls, ['openDescriptor']);

    await SharingService.instance.releaseFor(tool.id);
    expect(calls, ['openDescriptor', 'closeDescriptor']);
  });

  test('any other tool gets one copy inside the temp session', () async {
    final file = (await SharingService.instance.resolveFor(
      _tool(),
      _stream(),
    )).firstFile!;

    expect(calls, ['materialize']);
    expect(p(file.path), startsWith(p((await TempFileManager.sessionDir).path)));
  });

  test('a pipe-only provider falls back to a copy', () async {
    pipeOnly = true;
    final file = (await SharingService.instance.resolveFor(
      _tool(descriptors: true),
      _stream(),
    )).firstFile!;

    expect(calls, ['openDescriptor', 'materialize']);
    expect(file.isDescriptor, isFalse);
  });

  test('a streaming tool gets the URI untouched', () async {
    final data = _stream();
    final resolved = await SharingService.instance.resolveFor(
      _tool(streams: true),
      data,
    );

    expect(resolved, same(data));
    expect(calls, isEmpty);
  });

  test('a picked file is owned by its tool until release', () async {
    final path = await SharingService.instance.readablePathFor(
      'picker-tool',
      'content://provider/doc',
      name: 'doc.pdf',
      mimeType: 'application/pdf',
    );
    expect(path, '/proc/self/fd/42');

    await SharingService.instance.releaseFor('picker-tool');
    expect(calls, ['openDescriptor', 'closeDescriptor']);
  });

  test('reading bytes leaves no descriptor open', () async {
    final source = File('${work.path}/mod.xm')..writeAsBytesSync([1, 2, 3]);
    messenger.setMockMethodCallHandler(sharing, (call) async {
      calls.add(call.method);
      return call.method == 'openDescriptor'
          ? {'fd': 7, 'path': source.path}
          : true;
    });

    final bytes = await SharingService.instance.readContentBytes(
      'content://provider/mod',
    );

    expect(bytes, [1, 2, 3]);
    expect(calls, ['openDescriptor', 'closeDescriptor']);
  });

  test('open pages only hear about readable files', () async {
    final heard = <SharedData>[];
    final sub = SharingService.instance.onResolvedData.listen(heard.add);
    SharingService.instance.announce(_stream());
    SharingService.instance.announce(
      SharedData.single(
        SharedFile(path: '/tmp/a.txt', name: 'a.txt', mimeType: 'text/plain'),
      ),
    );
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();

    expect(heard.single.firstFile!.name, 'a.txt');
  });
}

String p(String path) => path.replaceAll('\\', '/');
