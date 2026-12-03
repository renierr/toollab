import 'dart:typed_data';

import 'package:sqflite/sqflite.dart';
import 'package:tool_lab/helpers/id_helper.dart';
import 'package:tool_lab/services/database_service.dart';
import 'package:tool_lab/tools/case_log/config.dart';
import 'package:tool_lab/tools/case_log/models/case_attachment.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';

enum CaseLogRecordKind { caseRecord, entry, attachment }

class CaseLogSyncRecord {
  final CaseLogRecordKind kind;
  final String shortId;
  final int updatedAt;
  final bool deleted;

  const CaseLogSyncRecord({
    required this.kind,
    required this.shortId,
    required this.updatedAt,
    required this.deleted,
  });
}

class CaseLogDbHelper {
  static const String casesTable = 'case_records';
  static const String entriesTable = 'case_entries';
  static const String attachmentsTable = 'case_attachments';

  static const Map<CaseLogRecordKind, String> _tables = {
    CaseLogRecordKind.caseRecord: casesTable,
    CaseLogRecordKind.entry: entriesTable,
    CaseLogRecordKind.attachment: attachmentsTable,
  };

  CaseLogDbHelper._();
  static final CaseLogDbHelper instance = CaseLogDbHelper._();

  ToolDatabase? _cachedDb;

  void resetCache() => _cachedDb = null;

  Future<ToolDatabase> _getDb() async {
    if (_cachedDb != null) return _cachedDb!;
    final db = await DatabaseService.instance.getToolDatabase(
      CaseLogTool.config.id,
    );
    await db.migrate(
      currentVersion: 2,
      onMigrate: (txn, oldVersion, newVersion) async {
        if (oldVersion < 1) {
          const sync = '''
            created_at INTEGER NOT NULL,
            updated_at INTEGER NOT NULL,
            deleted INTEGER NOT NULL DEFAULT 0,
            synced INTEGER NOT NULL DEFAULT 0''';
          await txn.execute('''
            CREATE TABLE ${txn.nameTable(casesTable)} (
              short_id TEXT PRIMARY KEY,
              title TEXT NOT NULL,
              counterparty TEXT NOT NULL DEFAULT '',
              reference TEXT NOT NULL DEFAULT '',
              status TEXT NOT NULL DEFAULT 'actionNeeded',
              summary TEXT NOT NULL DEFAULT '',
              next_step TEXT NOT NULL DEFAULT '',
              deadline_at INTEGER,
              linked_todo_id TEXT,
              tags TEXT NOT NULL DEFAULT '[]',
              $sync
            )''');
          await txn.execute('''
            CREATE TABLE ${txn.nameTable(entriesTable)} (
              short_id TEXT PRIMARY KEY,
              case_id TEXT NOT NULL,
              occurred_at INTEGER NOT NULL,
              direction TEXT NOT NULL DEFAULT 'note',
              channel TEXT NOT NULL DEFAULT 'other',
              title TEXT NOT NULL,
              body TEXT NOT NULL DEFAULT '',
              $sync
            )''');
          await txn.execute(
            'CREATE INDEX idx_${txn.nameTable(entriesTable)}_case '
            'ON ${txn.nameTable(entriesTable)}(case_id)',
          );
          await txn.execute('''
            CREATE TABLE ${txn.nameTable(attachmentsTable)} (
              short_id TEXT PRIMARY KEY,
              case_id TEXT NOT NULL,
              entry_id TEXT,
              name TEXT NOT NULL,
              mime_type TEXT NOT NULL,
              size INTEGER NOT NULL,
              data BLOB,
              thumbnail BLOB,
              $sync
            )''');
          await txn.execute(
            'CREATE INDEX idx_${txn.nameTable(attachmentsTable)}_case '
            'ON ${txn.nameTable(attachmentsTable)}(case_id)',
          );
        }
        if (oldVersion < 2) {
          await txn.execute(
            "ALTER TABLE ${txn.nameTable(casesTable)} ADD COLUMN contacts TEXT NOT NULL DEFAULT '[]'",
          );
          await txn.execute(
            "ALTER TABLE ${txn.nameTable(entriesTable)} ADD COLUMN participants TEXT NOT NULL DEFAULT '[]'",
          );
        }
      },
    );
    return _cachedDb = db;
  }

  String generateShortId() => randomId(10);

  Future<List<CaseRecord>> getCases() async {
    final db = await _getDb();
    final rows = await db.query(
      casesTable,
      where: 'deleted = 0',
      orderBy: 'updated_at DESC',
    );
    return rows.map(CaseRecord.fromMap).toList();
  }

  Future<CaseRecord?> getCase(String shortId) async {
    final db = await _getDb();
    final rows = await db.query(
      casesTable,
      where: 'short_id = ?',
      whereArgs: [shortId],
      limit: 1,
    );
    return rows.isEmpty ? null : CaseRecord.fromMap(rows.first);
  }

  Future<List<CaseEntry>> getEntries() async {
    final db = await _getDb();
    final rows = await db.query(
      entriesTable,
      where: 'deleted = 0',
      orderBy: 'occurred_at DESC, created_at DESC',
    );
    return rows.map(CaseEntry.fromMap).toList();
  }

  Future<CaseEntry?> getEntry(String shortId) async {
    final db = await _getDb();
    final rows = await db.query(
      entriesTable,
      where: 'short_id = ?',
      whereArgs: [shortId],
      limit: 1,
    );
    return rows.isEmpty ? null : CaseEntry.fromMap(rows.first);
  }

  Future<List<CaseAttachment>> getAttachments() async {
    final db = await _getDb();
    final rows = await db.query(
      attachmentsTable,
      columns: [
        'short_id',
        'case_id',
        'entry_id',
        'name',
        'mime_type',
        'size',
        'thumbnail',
        'created_at',
        'updated_at',
      ],
      where: 'deleted = 0',
      orderBy: 'created_at',
    );
    return rows.map(CaseAttachment.fromMap).toList();
  }

  Future<CaseAttachment?> getAttachment(String shortId) async {
    final db = await _getDb();
    final rows = await db.query(
      attachmentsTable,
      columns: [
        'short_id',
        'case_id',
        'entry_id',
        'name',
        'mime_type',
        'size',
        'thumbnail',
        'created_at',
        'updated_at',
        'deleted',
      ],
      where: 'short_id = ?',
      whereArgs: [shortId],
      limit: 1,
    );
    if (rows.isEmpty || rows.first['deleted'] == 1) return null;
    return CaseAttachment.fromMap(rows.first);
  }

  Future<Uint8List?> getAttachmentData(String shortId) async {
    final db = await _getDb();
    final rows = await db.query(
      attachmentsTable,
      columns: ['data'],
      where: 'short_id = ? AND deleted = 0',
      whereArgs: [shortId],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return rows.first['data'] as Uint8List?;
  }

  Future<void> upsertCase(CaseRecord record, {bool synced = false}) =>
      _upsert(casesTable, {...record.toRow(), 'synced': synced ? 1 : 0});

  Future<void> upsertEntry(CaseEntry entry, {bool synced = false}) =>
      _upsert(entriesTable, {...entry.toRow(), 'synced': synced ? 1 : 0});

  Future<void> insertCaseWithEntries(
    CaseRecord record,
    List<CaseEntry> entries, {
    bool synced = false,
  }) async {
    final db = await _getDb();
    final syncedFlag = synced ? 1 : 0;
    await db.transaction((txn) async {
      await txn.insert(casesTable, {
        ...record.toRow(),
        'synced': syncedFlag,
      }, conflictAlgorithm: ConflictAlgorithm.replace);
      for (final entry in entries) {
        await txn.insert(entriesTable, {
          ...entry.toRow(),
          'synced': syncedFlag,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
    });
  }

  Future<void> insertAttachment({
    required String shortId,
    required String caseId,
    String? entryId,
    required String name,
    required String mimeType,
    required Uint8List data,
    Uint8List? thumbnail,
    required int createdAt,
    required int updatedAt,
    bool synced = false,
  }) => _upsert(attachmentsTable, {
    'short_id': shortId,
    'case_id': caseId,
    'entry_id': entryId,
    'name': name,
    'mime_type': mimeType,
    'size': data.length,
    'data': data,
    'thumbnail': thumbnail,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'deleted': 0,
    'synced': synced ? 1 : 0,
  });

  Future<void> _upsert(String table, Map<String, Object?> row) async {
    final db = await _getDb();
    await db.insert(table, row, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> softDelete(CaseLogRecordKind kind, String shortId) async {
    final db = await _getDb();
    final values = <String, Object?>{
      'deleted': 1,
      'synced': 0,
      'updated_at': DateTime.now().millisecondsSinceEpoch,
    };
    if (kind == CaseLogRecordKind.attachment) {
      values['data'] = null;
      values['thumbnail'] = null;
    }
    await db.update(
      _tables[kind]!,
      values,
      where: 'short_id = ?',
      whereArgs: [shortId],
    );
  }

  Future<void> softDeleteCaseCascade(String caseId) async {
    final db = await _getDb();
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.transaction((txn) async {
      await txn.update(
        attachmentsTable,
        {
          'deleted': 1,
          'synced': 0,
          'updated_at': now,
          'data': null,
          'thumbnail': null,
        },
        where: 'case_id = ? AND deleted = 0',
        whereArgs: [caseId],
      );
      await txn.update(
        entriesTable,
        {'deleted': 1, 'synced': 0, 'updated_at': now},
        where: 'case_id = ? AND deleted = 0',
        whereArgs: [caseId],
      );
      await txn.update(
        casesTable,
        {'deleted': 1, 'synced': 0, 'updated_at': now},
        where: 'short_id = ?',
        whereArgs: [caseId],
      );
    });
  }

  Future<void> softDeleteEntryCascade(String entryId) async {
    final db = await _getDb();
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.transaction((txn) async {
      await txn.update(
        attachmentsTable,
        {
          'deleted': 1,
          'synced': 0,
          'updated_at': now,
          'data': null,
          'thumbnail': null,
        },
        where: 'entry_id = ? AND deleted = 0',
        whereArgs: [entryId],
      );
      await txn.update(
        entriesTable,
        {'deleted': 1, 'synced': 0, 'updated_at': now},
        where: 'short_id = ?',
        whereArgs: [entryId],
      );
    });
  }

  Future<List<CaseLogSyncRecord>> getSyncRecords() async {
    final db = await _getDb();
    final out = <CaseLogSyncRecord>[];
    for (final entry in _tables.entries) {
      final rows = await db.query(
        entry.value,
        columns: ['short_id', 'updated_at', 'deleted'],
      );
      for (final row in rows) {
        out.add(
          CaseLogSyncRecord(
            kind: entry.key,
            shortId: row['short_id'] as String,
            updatedAt: row['updated_at'] as int? ?? 0,
            deleted: (row['deleted'] as int? ?? 0) == 1,
          ),
        );
      }
    }
    return out;
  }

  Future<void> markPulledDeleted(
    CaseLogRecordKind kind,
    String shortId,
    int updatedAt,
  ) async {
    final db = await _getDb();
    final table = _tables[kind]!;
    final values = <String, Object?>{
      'deleted': 1,
      'synced': 1,
      'updated_at': updatedAt,
    };
    if (kind == CaseLogRecordKind.attachment) {
      values['data'] = null;
      values['thumbnail'] = null;
    }
    final count = await db.update(
      table,
      values,
      where: 'short_id = ?',
      whereArgs: [shortId],
    );
    if (count == 0) {
      final tombstone = switch (kind) {
        CaseLogRecordKind.caseRecord => {
          'short_id': shortId,
          'title': '',
          'created_at': updatedAt,
          ...values,
        },
        CaseLogRecordKind.entry => {
          'short_id': shortId,
          'case_id': '',
          'occurred_at': updatedAt,
          'title': '',
          'created_at': updatedAt,
          ...values,
        },
        CaseLogRecordKind.attachment => {
          'short_id': shortId,
          'case_id': '',
          'name': '',
          'mime_type': 'application/octet-stream',
          'size': 0,
          'created_at': updatedAt,
          ...values,
        },
      };
      await db.insert(
        table,
        tombstone,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  Future<void> finalizeSync(
    CaseLogRecordKind kind,
    String shortId,
    bool wasDeleted,
  ) async {
    final db = await _getDb();
    final table = _tables[kind]!;
    if (wasDeleted) {
      await db.delete(table, where: 'short_id = ?', whereArgs: [shortId]);
    } else {
      await db.update(
        table,
        {'synced': 1},
        where: 'short_id = ?',
        whereArgs: [shortId],
      );
    }
  }
}
