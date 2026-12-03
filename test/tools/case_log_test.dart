import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:tool_lab/l10n/app_localization_delegates.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/l10n/app_localizations_en.dart';
import 'package:tool_lab/services/database_service.dart';
import 'package:tool_lab/tools/case_log/case_log_db_helper.dart';
import 'package:tool_lab/tools/case_log/case_log_export.dart';
import 'package:tool_lab/tools/case_log/case_log_import.dart';
import 'package:tool_lab/tools/case_log/case_log_sync_delegate.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
import 'package:tool_lab/tools/case_log/widgets/case_edit_page.dart';
import 'package:tool_lab/tools/case_log/widgets/case_entry_edit_page.dart';
import 'package:tool_lab/tools/todo/models/todo_task.dart';
import 'package:tool_lab/tools/todo/todo_db_helper.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('en');
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    DatabaseService.instance.dbPathOverride = inMemoryDatabasePath;
  });

  tearDownAll(() async {
    CaseLogDbHelper.instance.resetCache();
    TodoDbHelper.instance.resetCache();
    await DatabaseService.instance.close();
    DatabaseService.instance.dbPathOverride = null;
  });

  test('CaseLog DB CRUD, attachments and sync delegate round-trip', () async {
    final db = CaseLogDbHelper.instance;
    final delegate = CaseLogSyncDelegate();
    final now = DateTime.now().millisecondsSinceEpoch;

    final record = CaseRecord(
      shortId: 'case000001',
      title: 'Heating defect',
      contacts: const ['Landlord GmbH', 'CC: Tenants Union'],
      reference: 'AZ-42',
      status: CaseStatus.waiting,
      summary: 'Defect reported, waiting for technician date.',
      nextStep: 'Follow up if no reply by Friday',
      deadlineAt: now + 86400000 * 7,
      createdAt: now,
      updatedAt: now,
    );
    await db.upsertCase(record);

    final entry = CaseEntry(
      shortId: 'ent0000001',
      caseId: record.shortId,
      occurredAt: now,
      direction: CaseEntryDirection.outgoing,
      channel: CaseEntryChannel.email,
      title: 'Sent initial defect notice',
      body: 'Requested repair within 14 days.',
      participants: const ['Landlord GmbH', 'CC: Tenants Union'],
      createdAt: now,
      updatedAt: now,
    );
    await db.upsertEntry(entry);

    final bytes = Uint8List.fromList(utf8.encode('proof-document'));
    await db.insertAttachment(
      shortId: 'att0000001',
      caseId: record.shortId,
      entryId: entry.shortId,
      name: 'notice.txt',
      mimeType: 'text/plain',
      data: bytes,
      createdAt: now,
      updatedAt: now,
    );

    final syncRecords = await delegate.getLocalSyncRecords();
    final ids = syncRecords.map((r) => r['id'] as String).toSet();
    expect(ids, containsAll(['c_case000001', 'e_ent0000001', 'a_att0000001']));

    final casePayload = await delegate.getLocalRecordData('c_case000001');
    expect(casePayload?['title'], 'Heating defect');
    expect(casePayload?['contacts'], ['Landlord GmbH', 'CC: Tenants Union']);

    final entryPayload = await delegate.getLocalRecordData('e_ent0000001');
    expect(entryPayload?['participants'], ['Landlord GmbH', 'CC: Tenants Union']);

    final attPayload = await delegate.getLocalRecordData('a_att0000001');
    expect((attPayload?['data'] as Map)['__type'], 'blob');

    // Simulate pulling a new case & entry from another device.
    await delegate.savePulledRecord(
      id: 'c_case000002',
      data: {
        'title': 'Warranty claim',
        'status': 'actionNeeded',
        'summary': 'Waiting for return label',
        'createdAt': now,
      },
      updatedAt: now + 100,
      deleted: false,
    );
    final pulled = await db.getCase('case000002');
    expect(pulled, isNotNull);
    expect(pulled!.title, 'Warranty claim');
    expect(pulled.status, CaseStatus.actionNeeded);
  });

  test('CaseLogExport builds chronological Markdown and valid PDF', () async {
    final l10n = AppLocalizationsEn();
    final t1 = DateTime(2026, 11, 1, 9, 0).millisecondsSinceEpoch;
    final t2 = DateTime(2026, 11, 5, 14, 30).millisecondsSinceEpoch;
    final record = CaseRecord(
      shortId: 'exp1',
      title: 'Bedroom Heating',
      contacts: const ['Hausverwaltung', 'CC: Mieterverein'],
      reference: 'Ref 99',
      status: CaseStatus.deadline,
      summary: 'Still cold',
      nextStep: 'Escalate',
      deadlineAt: t2,
      createdAt: t1,
      updatedAt: t2,
    );
    final entries = [
      CaseEntry(
        shortId: 'e2',
        caseId: 'exp1',
        occurredAt: t2,
        direction: CaseEntryDirection.incoming,
        channel: CaseEntryChannel.email,
        title: 'Landlord replied',
        body: 'Technician scheduled',
        participants: const ['Hausverwaltung'],
        createdAt: t2,
        updatedAt: t2,
      ),
      CaseEntry(
        shortId: 'e1',
        caseId: 'exp1',
        occurredAt: t1,
        direction: CaseEntryDirection.outgoing,
        channel: CaseEntryChannel.email,
        title: 'Initial notice',
        body: 'Radiator stays cold',
        participants: const ['Hausverwaltung', 'CC: Mieterverein'],
        createdAt: t1,
        updatedAt: t1,
      ),
    ];

    final md = CaseLogExport.buildMarkdown(
      record: record,
      entries: entries,
      attachments: const [],
      l10n: l10n,
    );
    expect(md.indexOf('Initial notice'), lessThan(md.indexOf('Landlord replied')));
    expect(md, contains('Hausverwaltung'));

    final pdfBytes = await CaseLogExport.buildPdf(
      record: record,
      entries: entries,
      attachments: const [],
      loadBytes: (_) async => null,
      l10n: l10n,
    );
    expect(pdfBytes.length, greaterThan(500));
    expect(utf8.decode(pdfBytes.sublist(0, 5)), '%PDF-');
  });

  test('TodoTask persists and syncs caseId link', () async {
    final todoDb = TodoDbHelper.instance;
    final now = DateTime.now().millisecondsSinceEpoch;
    final task = TodoTask(
      shortId: 'todo000001',
      listId: 'INBOX',
      title: 'Follow up with landlord',
      caseId: 'case000001',
      sortOrder: 1,
      createdAt: now,
      updatedAt: now,
    );
    await todoDb.upsertTask(task);
    final loaded = await todoDb.getTask('todo000001');
    expect(loaded?.caseId, 'case000001');
    expect(loaded?.toJson()['caseId'], 'case000001');
  });

  test('Markdown export round-trips losslessly through CaseLogImport', () {
    final l10n = AppLocalizationsEn();
    final t1 = DateTime(2026, 11, 1, 9, 15).millisecondsSinceEpoch;
    final t2 = DateTime(2026, 11, 5, 14, 30).millisecondsSinceEpoch;
    final deadline = DateTime(2026, 11, 20).millisecondsSinceEpoch;

    final record = CaseRecord(
      shortId: 'rt1',
      title: 'Heating defect: Bedroom',
      contacts: const ['Hausverwaltung Müller', 'CC: Mieterverein'],
      reference: 'AZ-2026-441',
      status: CaseStatus.waiting,
      summary: 'Waiting for technician.\n\n- [ ] Check temperature log',
      nextStep: 'Announce rent reduction if no reply',
      deadlineAt: deadline,
      tags: const ['housing', 'defect'],
      createdAt: t1,
      updatedAt: t2,
    );
    final entries = [
      CaseEntry(
        shortId: 'e1',
        caseId: 'rt1',
        occurredAt: t1,
        direction: CaseEntryDirection.outgoing,
        channel: CaseEntryChannel.email,
        title: 'Initial defect notice',
        body: 'Requested repair within **14 days**.',
        participants: const ['Hausverwaltung Müller', 'CC: Mieterverein'],
        createdAt: t1,
        updatedAt: t1,
      ),
      CaseEntry(
        shortId: 'e2',
        caseId: 'rt1',
        occurredAt: t2,
        direction: CaseEntryDirection.incoming,
        channel: CaseEntryChannel.phone,
        title: 'Callback from management',
        body: 'Promised plumber visit.',
        participants: const ['Hausverwaltung Müller'],
        createdAt: t2,
        updatedAt: t2,
      ),
    ];

    final md = CaseLogExport.buildMarkdown(
      record: record,
      entries: entries,
      attachments: const [],
      l10n: l10n,
    );
    final parsed = CaseLogImport.parseMarkdown(md);
    expect(parsed.isValid, isTrue);
    expect(parsed.title, record.title);
    expect(parsed.status, CaseStatus.waiting);
    expect(parsed.contacts, record.contacts);
    expect(parsed.reference, record.reference);
    expect(parsed.deadlineAt, deadline);
    expect(parsed.nextStep, record.nextStep);
    expect(parsed.tags, record.tags);
    expect(parsed.summary, contains('Check temperature log'));
    expect(parsed.entries, hasLength(2));
    expect(parsed.entries[0].direction, CaseEntryDirection.outgoing);
    expect(parsed.entries[0].channel, CaseEntryChannel.email);
    expect(parsed.entries[0].participants, [
      'Hausverwaltung Müller',
      'CC: Mieterverein',
    ]);
    expect(parsed.entries[0].body, contains('**14 days**'));
    expect(parsed.entries[1].occurredAt, t2);
  });

  test('CaseLogImport parses German AI-formatted Markdown', () {
    const sample = '''---
title: Wasserschaden Bad
status: frist
contacts:
  - Vermieter Schmidt
  - Hausverwaltung
reference: Ticket 77
deadline: 15.12.2026
next_step: Gutachter anrufen
---

## Stand

Decke feucht, Trocknungsgerät läuft.

## Verlauf

### 01.12.2026 08:30 | gesendet | mail | Schaden gemeldet
Empfänger: Vermieter Schmidt, Hausverwaltung

Fotos geschickt.

### 03.12.2026 | empfangen | brief | Bestätigung
Gutachter kommt nächste Woche.
''';
    final parsed = CaseLogImport.parseMarkdown(sample);
    expect(parsed.isValid, isTrue);
    expect(parsed.title, 'Wasserschaden Bad');
    expect(parsed.status, CaseStatus.deadline);
    expect(parsed.contacts, ['Vermieter Schmidt', 'Hausverwaltung']);
    expect(parsed.deadlineAt, DateTime(2026, 12, 15).millisecondsSinceEpoch);
    expect(parsed.entries, hasLength(2));
    expect(parsed.entries[0].direction, CaseEntryDirection.outgoing);
    expect(parsed.entries[0].channel, CaseEntryChannel.email);
    expect(parsed.entries[0].participants, [
      'Vermieter Schmidt',
      'Hausverwaltung',
    ]);
    expect(parsed.entries[1].direction, CaseEntryDirection.incoming);
    expect(parsed.entries[1].channel, CaseEntryChannel.letter);
  });

  testWidgets('CaseEditPage prompts to save or discard unsaved changes on back', (
    tester,
  ) async {
    final l10n = AppLocalizationsEn();
    CaseEditResult? returned;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                returned = await CaseEditPage.push(context);
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    // Unchanged page pops without a dialog.
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Open'), findsOneWidget);

    // Reopen, edit title, then press back -> dialog appears.
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Leaking roof');
    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text(l10n.unsavedChangesTitle), findsOneWidget);

    // Keep editing closes dialog and stays on page.
    await tester.tap(find.text(l10n.unsavedChangesKeepEditing));
    await tester.pumpAndSettle();
    expect(find.byType(CaseEditPage), findsOneWidget);

    // Back -> Save pops with the edited result.
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.text(l10n.commonSave),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Open'), findsOneWidget);
    expect(returned?.title, 'Leaking roof');
  });

  testWidgets('CaseEntryEditPage prompts and discards changes on back', (
    tester,
  ) async {
    final l10n = AppLocalizationsEn();
    CaseEntryResult? returned;

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                returned = await CaseEntryEditPage.push(context);
              },
              child: const Text('Open'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'Called landlord');
    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text(l10n.unsavedChangesTitle), findsOneWidget);
    await tester.tap(find.text(l10n.unsavedChangesDiscard));
    await tester.pumpAndSettle();

    expect(find.text('Open'), findsOneWidget);
    expect(returned, isNull);
  });
}
