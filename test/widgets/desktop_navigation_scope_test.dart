import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/widgets/desktop_navigation_scope.dart';
import 'package:tool_lab/widgets/focus_outline.dart';

void main() {
  testWidgets(
    'arrow and page keys smoothly scroll without stealing TextField',
    (tester) async {
      final scrollController = ScrollController();
      addTearDown(scrollController.dispose);

      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => DesktopNavigationScope(child: child!),
          home: Scaffold(
            body: ListView.builder(
              controller: scrollController,
              itemCount: 50,
              itemBuilder: (_, index) => index == 0
                  ? const TextField()
                  : SizedBox(height: 60, child: Text('Row $index')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(scrollController.offset, 0.0);

      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      final afterOneArrow = scrollController.offset;
      expect(afterOneArrow, greaterThan(0.0));

      // Repeated presses chain smoothly further down.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pump(const Duration(milliseconds: 40));
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(scrollController.offset, greaterThan(afterOneArrow * 2));

      // Page up returns toward the top.
      await tester.sendKeyEvent(LogicalKeyboardKey.pageUp);
      await tester.pumpAndSettle();
      expect(scrollController.offset, 0.0);

      // Focused text field keeps arrow keys and does not activate focus rings.
      await tester.tap(find.byType(TextField));
      await tester.pump();
      expect(KeyboardNavigation.active.value, isFalse);
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(scrollController.offset, 0.0);
      expect(KeyboardNavigation.active.value, isFalse);
    },
  );

  testWidgets(
    'keyboard navigation lights FocusOutline and steps between cards, tap clears it',
    (tester) async {
      FocusManager.instance.highlightStrategy =
          FocusHighlightStrategy.alwaysTraditional;
      addTearDown(
        () => FocusManager.instance.highlightStrategy =
            FocusHighlightStrategy.automatic,
      );

      final nodes = [FocusNode(), FocusNode(), FocusNode()];
      for (final node in nodes) {
        addTearDown(node.dispose);
      }

      await tester.pumpWidget(
        MaterialApp(
          builder: (context, child) => DesktopNavigationScope(child: child!),
          home: Scaffold(
            body: ListView(
              children: [
                for (var i = 0; i < nodes.length; i++)
                  FocusOutline(
                    glow: false,
                    child: InkWell(
                      focusNode: nodes[i],
                      onTap: () {},
                      child: SizedBox(height: 80, child: Text('Post $i')),
                    ),
                  ),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      Color borderColor(int index) {
        final decoration =
            tester
                    .widget<AnimatedContainer>(
                      find.byType(AnimatedContainer).at(index),
                    )
                    .foregroundDecoration!
                as BoxDecoration;
        return decoration.border!.top.color;
      }

      // Mouse/initial focus starts without a keyboard ring.
      nodes[0].requestFocus();
      await tester.pumpAndSettle();
      expect(KeyboardNavigation.active.value, isFalse);
      expect(borderColor(0), Colors.transparent);

      // Arrow down activates keyboard mode, moves to Post 1, and lights its ring.
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(KeyboardNavigation.active.value, isTrue);
      expect(nodes[1].hasPrimaryFocus, isTrue);
      expect(borderColor(0), Colors.transparent);
      expect(borderColor(1), AppTheme.accentBlue);

      // Pointer tap clears the keyboard ring.
      await tester.tap(find.text('Post 2'));
      await tester.pumpAndSettle();
      expect(KeyboardNavigation.active.value, isFalse);
      expect(borderColor(1), Colors.transparent);

      // Pressing J (e.g. X Feed / News) re-activates keyboard mode.
      nodes[1].requestFocus();
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.keyJ);
      await tester.pumpAndSettle();
      expect(KeyboardNavigation.active.value, isTrue);
      expect(borderColor(1), AppTheme.accentBlue);
    },
  );
}
