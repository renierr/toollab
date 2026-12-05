import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:tool_lab/helpers/tool_sync_helper.dart';
import 'package:tool_lab/l10n/app_localization_delegates.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/l10n/app_localizations_en.dart';
import 'package:tool_lab/providers/app_state.dart';
import 'package:tool_lab/services/app_http_client.dart';
import 'package:tool_lab/services/database_service.dart';
import 'package:tool_lab/services/settings_service.dart';
import 'package:tool_lab/services/sync_service.dart';
import 'package:tool_lab/tools/case_log/case_log_state.dart';
import 'package:tool_lab/tools/case_log/case_log_sync_delegate.dart';
import 'package:tool_lab/tools/case_log/config.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockClient client;
  var requests = 0;

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    DatabaseService.instance.dbPathOverride = inMemoryDatabasePath;
  });

  setUp(() async {
    requests = 0;
    client = MockClient((request) async {
      requests++;
      return http.Response('{"success":true,"status":"ok","records":[]}', 200);
    });
    AppHttpClient.testClient = client;
    await DatabaseService.instance.close();
  });

  tearDown(() {
    AppHttpClient.testClient = null;
    client.close();
  });

  tearDownAll(() async {
    await DatabaseService.instance.close();
    DatabaseService.instance.dbPathOverride = null;
  });

  test(
    'disabling global sync blocks AppState, CaseLogState and direct SyncService calls',
    () async {
      final settings = await SettingsService.init();
      final appState = AppState(settings);
      addTearDown(appState.dispose);

      await appState.saveSyncSettings(
        enabled: false,
        url: 'https://sync.example.invalid',
        userId: 'user1',
      );

      expect(appState.syncsTool(CaseLogTool.config.id), isFalse);
      expect(await appState.syncWithBackend([CaseLogSyncDelegate()]), isNull);

      final caseState = CaseLogState();
      addTearDown(caseState.dispose);
      expect(await caseState.syncNow(appState), isNull);

      await expectLater(
        SyncService.sync(
          baseUrl: 'https://sync.example.invalid',
          userId: 'user1',
          delegate: CaseLogSyncDelegate(),
        ),
        throwsStateError,
      );
      await expectLater(
        SyncService.pullRecords(
          baseUrl: 'https://sync.example.invalid',
          userId: 'user1',
          toolId: CaseLogTool.config.id,
          ids: const ['c_1'],
        ),
        throwsStateError,
      );
      expect(requests, 0);
    },
  );

  test(
    'disabling global sync in persisted settings blocks direct SyncService calls without AppState',
    () async {
      final settings = await SettingsService.init();
      await settings.setSyncEnabled(false);

      await expectLater(
        SyncService.sync(
          baseUrl: 'https://sync.example.invalid',
          userId: 'user1',
          delegate: CaseLogSyncDelegate(),
        ),
        throwsStateError,
      );
      expect(requests, 0);
    },
  );

  test(
    'ToolSyncHelper.blockedReason checks global switch before URL and tool switch',
    () async {
      final settings = await SettingsService.init();
      final appState = AppState(settings);
      addTearDown(appState.dispose);
      final l10n = AppLocalizationsEn();

      await appState.saveSyncSettings(
        enabled: false,
        url: 'https://sync.example.invalid',
        userId: 'user1',
      );
      expect(
        ToolSyncHelper.blockedReason(appState, CaseLogTool.config.id, l10n),
        l10n.coreSyncDisabled,
      );

      await appState.saveSyncSettings(enabled: true, url: '', userId: 'user1');
      expect(
        ToolSyncHelper.blockedReason(appState, CaseLogTool.config.id, l10n),
        l10n.coreSyncFailedNoUrl,
      );

      await appState.saveSyncSettings(
        enabled: true,
        url: 'https://sync.example.invalid',
        userId: 'user1',
      );
      await appState.setToolSyncEnabled(CaseLogTool.config.id, false);
      expect(
        ToolSyncHelper.blockedReason(appState, CaseLogTool.config.id, l10n),
        l10n.coreSyncToolDisabled,
      );

      await appState.setToolSyncEnabled(CaseLogTool.config.id, true);
      expect(
        ToolSyncHelper.blockedReason(appState, CaseLogTool.config.id, l10n),
        isNull,
      );
    },
  );

  testWidgets(
    'ToolSyncHelper.syncTool refuses manual sync when global sync is off',
    (tester) async {
      final appState = await tester.runAsync(() async {
        final settings = await SettingsService.init();
        final state = AppState(settings);
        await state.reloadFromDatabase();
        await state.saveSyncSettings(
          enabled: false,
          url: 'https://sync.example.invalid',
          userId: 'user1',
        );
        return state;
      });
      addTearDown(appState!.dispose);

      Map<String, int>? result;
      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: Builder(
                builder: (context) => TextButton(
                  onPressed: () async {
                    result = await ToolSyncHelper.syncTool(
                      context,
                      CaseLogSyncDelegate(),
                    );
                  },
                  child: const Text('Sync'),
                ),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Sync'));
      await tester.pump();

      expect(result, isNull);
      expect(requests, 0);
      expect(find.text(AppLocalizationsEn().coreSyncDisabled), findsOneWidget);
    },
  );
}
