@Timeout(Duration(minutes: 1))
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/l10n/app_localization_delegates.dart';
import 'package:tool_lab/tools/file_hub/widgets/viewers/hub_parsed_view.dart';

String _upper(Uint8List bytes) => utf8.decode(bytes).toUpperCase();

void main() {
  testWidgets('parses in an isolate from inside a widget tree', (tester) async {
    final dir = await tester.runAsync(
      () => Directory.systemTemp.createTemp('hub_parsed_view'),
    );
    addTearDown(() => dir!.deleteSync(recursive: true));
    final file = File('${dir!.path}/mail.eml')..writeAsStringSync('hello');

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        home: HubParsedView<String>(
          path: file.path,
          parse: _upper,
          builder: (context, value) => Text(value),
        ),
      ),
    );
    // File I/O and the isolate run on the real event loop, step by step.
    for (var i = 0; i < 50 && find.text('HELLO').evaluate().isEmpty; i++) {
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
    }

    expect(find.text('HELLO'), findsOneWidget);
  });
}
