import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/l10n/app_localization_delegates.dart';
import 'package:tool_lab/providers/app_state.dart';
import 'package:tool_lab/tools/x_feed/x_feed_page.dart';
import 'package:tool_lab/tools/x_feed/x_feed_state.dart';

class _AppState extends ChangeNotifier implements AppState {
  @override
  bool get tvMode => false;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _LoggedInXFeedState extends XFeedState {
  @override
  XSessionStatus get status => XSessionStatus.loggedIn;

  @override
  Future<void> init() async {}
}

void main() {
  testWidgets('Esc on the refresh button leaves the tool like back', (
    tester,
  ) async {
    final state = _LoggedInXFeedState();
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const Scaffold(body: Text('home')),
        ),
        GoRoute(path: '/x-feed', builder: (_, _) => const XFeedPage()),
      ],
    );
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<AppState>(create: (_) => _AppState()),
          ChangeNotifierProvider<XFeedState>.value(value: state),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    );
    unawaited(router.push('/x-feed'));
    await tester.pumpAndSettle();

    final refresh = tester.widget<IconButton>(
      find.ancestor(
        of: find.descendant(
          of: find.byType(AppBar),
          matching: find.byIcon(Icons.refresh),
        ),
        matching: find.byType(IconButton),
      ),
    );
    refresh.focusNode!.requestFocus();
    await tester.pumpAndSettle();
    expect(refresh.focusNode!.hasFocus, isTrue);

    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();

    expect(find.byType(XFeedPage), findsNothing);
    expect(find.text('home'), findsOneWidget);
  });
}
