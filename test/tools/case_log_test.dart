import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:tool_lab/l10n/app_localizations_en.dart';
import 'package:tool_lab/services/database_service.dart';
import 'package:tool_lab/tools/case_log/case_log_db_helper.dart';
import 'package:tool_lab/tools/case_log/case_log_export.dart';
import 'package:tool_lab/tools/case_log/case_log_sync_delegate.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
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
}
