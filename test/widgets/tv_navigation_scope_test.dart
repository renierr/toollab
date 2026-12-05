import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/l10n/app_localization_delegates.dart';
import 'package:tool_lab/tools/chiptune/widgets/chiptune_seek_bar.dart';
import 'package:tool_lab/tools/chiptune/widgets/chiptune_transport_bar.dart';
import 'package:tool_lab/widgets/tv_navigation_scope.dart';

void main() {
  Future<void> pumpForm(WidgetTester tester, {required bool enabled}) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TvNavigationScope(
            enabled: enabled,
            child: Column(
              children: [
                const TextField(),
                ElevatedButton(onPressed: () {}, child: const Text('Next')),
              ],
            ),
          ),
        ),
      ),
    );
  }

  bool fieldHasFocus(WidgetTester tester) {
    return tester
        .widget<EditableText>(find.byType(EditableText))
        .focusNode
        .hasFocus;
  }

  testWidgets('arrow down leaves a focused text field', (tester) async {
    await pumpForm(tester, enabled: true);
    await tester.tap(find.byType(TextField));
    await tester.pump();
    expect(fieldHasFocus(tester), isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();

    expect(fieldHasFocus(tester), isFalse);
  });

  testWidgets('without TV mode the field keeps the arrow keys', (tester) async {
    await pumpForm(tester, enabled: false);
    await tester.tap(find.byType(TextField));
    await tester.pump();

    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();

    expect(fieldHasFocus(tester), isTrue);
  });

  testWidgets('arrow down/up leaves a slider in both TV and desktop mode', (
    tester,
  ) async {
    for (final enabled in [false, true]) {
      final sliderNode = FocusNode();
      final buttonNode = FocusNode();
      addTearDown(sliderNode.dispose);
      addTearDown(buttonNode.dispose);

      double value = 0.5;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TvNavigationScope(
              enabled: enabled,
              child: Column(
                children: [
                  StatefulBuilder(
                    builder: (context, setState) => Slider(
                      focusNode: sliderNode,
                      value: value,
                      onChanged: (v) => setState(() => value = v),
                    ),
                  ),
                  ElevatedButton(
                    focusNode: buttonNode,
                    onPressed: () {},
                    child: const Text('Below'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      sliderNode.requestFocus();
      await tester.pump();
      expect(sliderNode.hasFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(value, greaterThan(0.5));
      expect(sliderNode.hasFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      expect(buttonNode.hasFocus, isTrue);
    }
  });

  testWidgets(
    'arrow down/up scrolls read-only page immediately without prior focus on desktop and TV',
    (tester) async {
      for (final enabled in [false, true]) {
        final scrollController = ScrollController();
        addTearDown(scrollController.dispose);

        await tester.pumpWidget(
          MaterialApp(
            home: TvNavigationScope(
              enabled: enabled,
              child: Scaffold(
                appBar: AppBar(
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {},
                  ),
                ),
                body: ListView.builder(
                  controller: scrollController,
                  itemCount: 40,
                  itemBuilder: (_, index) =>
                      SizedBox(height: 60, child: Text('Row $index')),
                ),
              ),
            ),
          ),
        );

        expect(scrollController.offset, 0.0);

        await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
        await tester.pumpAndSettle();
        expect(scrollController.offset, greaterThan(0.0));

        await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
        await tester.pumpAndSettle();
        expect(scrollController.offset, 0.0);
      }
    },
  );

  testWidgets(
    'pushed read-only route under MaterialApp.builder scrolls on arrow down/up',
    (tester) async {
      final scrollController = ScrollController();
      addTearDown(scrollController.dispose);

      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) =>
              TvNavigationScope(enabled: false, child: child!),
          home: Builder(
            builder: (context) => Scaffold(
              body: ElevatedButton(
                autofocus: true,
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => Scaffold(
                        appBar: AppBar(
                          leading: IconButton(
                            icon: const Icon(Icons.arrow_back),
                            onPressed: () {},
                          ),
                        ),
                        body: ListView.builder(
                          controller: scrollController,
                          itemCount: 40,
                          itemBuilder: (_, index) =>
                              SizedBox(height: 60, child: Text('Row $index')),
                        ),
                      ),
                    ),
                  );
                },
                child: const Text('Open Device Info'),
              ),
            ),
          ),
        ),
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pumpAndSettle();
      expect(scrollController.offset, 0.0);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(scrollController.offset, greaterThan(0.0));

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pumpAndSettle();
      expect(scrollController.offset, 0.0);
    },
  );

  testWidgets(
    'chiptune transport play/stop buttons are reachable between seek bar and volume slider',
    (tester) async {
      bool stopped = false;
      double seeked = 0.1;
      double volume = 0.7;

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) =>
              TvNavigationScope(enabled: true, child: child!),
          home: Scaffold(
            body: StatefulBuilder(
              builder: (context, setState) => Column(
                children: [
                  ChiptuneSeekBar(
                    elapsed: const Duration(seconds: 10),
                    total: const Duration(seconds: 100),
                    onSeekFraction: (f) => setState(() => seeked = f),
                  ),
                  ChiptuneTransportBar(
                    isPlaying: true,
                    looping: false,
                    volume: volume,
                    onPlayPause: () {},
                    onStop: () => setState(() => stopped = true),
                    onLoopChanged: (_) {},
                    onVolumeChanged: (v) => setState(() => volume = v),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      // 1st ArrowDown focuses ChiptuneSeekBar.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(seeked, greaterThan(0.1));

      // 2nd ArrowDown moves from ChiptuneSeekBar to the transport buttons row.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();

      final stopFinder = find.byIcon(Icons.stop);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowLeft);
      await tester.pump();
      for (int i = 0; i < 4; i++) {
        final primaryContext = FocusManager.instance.primaryFocus?.context;
        if (primaryContext != null &&
            find
                .descendant(
                  of: find.byWidget(primaryContext.widget),
                  matching: stopFinder,
                )
                .evaluate()
                .isNotEmpty) {
          break;
        }
        await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
        await tester.pump();
      }

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(stopped, isTrue);

      // 3rd ArrowDown moves from the transport buttons to the volume slider.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowRight);
      await tester.pump();
      expect(volume, greaterThan(0.7));
    },
  );

  testWidgets(
    'floating overlay button outside Navigator FocusScope is reachable and escapable',
    (tester) async {
      final pageButtonNode = FocusNode(debugLabel: 'PageButton');
      final overlayButtonNode = FocusNode(debugLabel: 'OverlayButton');
      addTearDown(pageButtonNode.dispose);
      addTearDown(overlayButtonNode.dispose);

      bool overlayPressed = false;
      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => TvNavigationScope(
            enabled: true,
            child: Stack(
              children: [
                child!,
                Positioned(
                  left: 12,
                  bottom: 12,
                  child: IconButton(
                    focusNode: overlayButtonNode,
                    icon: const Icon(Icons.music_note_outlined),
                    onPressed: () => overlayPressed = true,
                  ),
                ),
              ],
            ),
          ),
          home: Scaffold(
            body: Align(
              alignment: Alignment.bottomLeft,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: ElevatedButton(
                  focusNode: pageButtonNode,
                  onPressed: () {},
                  child: const Text('Page Action'),
                ),
              ),
            ),
          ),
        ),
      );

      pageButtonNode.requestFocus();
      await tester.pump();
      expect(pageButtonNode.hasFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      expect(overlayButtonNode.hasFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(overlayPressed, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowUp);
      await tester.pump();
      expect(pageButtonNode.hasFocus, isTrue);
    },
  );

  testWidgets(
    'SelectionArea content wrapper does not trap directional focus or take focus ring',
    (tester) async {
      final topButtonNode = FocusNode(debugLabel: 'TopButton');
      final innerButtonNode = FocusNode(debugLabel: 'InnerButton');
      addTearDown(topButtonNode.dispose);
      addTearDown(innerButtonNode.dispose);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TvNavigationScope(
              enabled: true,
              child: Column(
                children: [
                  ElevatedButton(
                    focusNode: topButtonNode,
                    onPressed: () {},
                    child: const Text('Top'),
                  ),
                  Expanded(
                    child: SelectionArea(
                      child: ListView(
                        children: [
                          const Text('Selectable text block'),
                          ElevatedButton(
                            focusNode: innerButtonNode,
                            onPressed: () {},
                            child: const Text('Inner'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      topButtonNode.requestFocus();
      await tester.pump();
      expect(topButtonNode.hasFocus, isTrue);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump();
      expect(innerButtonNode.hasFocus, isTrue);
    },
  );

  testWidgets('arrow keys do not leave a dialog for an app-wide overlay', (
    tester,
  ) async {
    final overlayButtonNode = FocusNode(debugLabel: 'OverlayButton');
    final dialogButtonNode = FocusNode(debugLabel: 'DialogButton');
    addTearDown(overlayButtonNode.dispose);
    addTearDown(dialogButtonNode.dispose);

    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => TvNavigationScope(
          enabled: true,
          child: Stack(
            children: [
              child!,
              Positioned(
                left: 12,
                bottom: 12,
                child: IconButton(
                  focusNode: overlayButtonNode,
                  icon: const Icon(Icons.music_note_outlined),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ),
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => AlertDialog(
                    content: const Text('Dialog'),
                    actions: [
                      TextButton(
                        focusNode: dialogButtonNode,
                        onPressed: () {},
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                ),
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    dialogButtonNode.requestFocus();
    await tester.pump();

    for (final key in [
      LogicalKeyboardKey.arrowDown,
      LogicalKeyboardKey.arrowLeft,
    ]) {
      await tester.sendKeyEvent(key);
      await tester.pump();
      expect(overlayButtonNode.hasFocus, isFalse);
    }
  });

  testWidgets('a FocusTargetNode around a scrollable stays a focus target', (
    tester,
  ) async {
    final topButtonNode = FocusNode(debugLabel: 'TopButton');
    final gridNode = FocusTargetNode(debugLabel: 'Grid');
    addTearDown(topButtonNode.dispose);
    addTearDown(gridNode.dispose);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: TvNavigationScope(
            enabled: true,
            child: Column(
              children: [
                ElevatedButton(
                  focusNode: topButtonNode,
                  onPressed: () {},
                  child: const Text('Top'),
                ),
                Expanded(
                  child: Focus(
                    focusNode: gridNode,
                    child: ListView(children: const [Text('Row')]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    topButtonNode.requestFocus();
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    expect(gridNode.hasFocus, isTrue);
  });
}
