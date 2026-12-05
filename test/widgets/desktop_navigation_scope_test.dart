import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/widgets/desktop_navigation_scope.dart';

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

      // Focused text field keeps arrow keys.
      await tester.tap(find.byType(TextField));
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
      await tester.pumpAndSettle();
      expect(scrollController.offset, 0.0);
    },
  );
}
