import 'dart:convert';
import 'dart:typed_data';

import 'package:tool_lab/services/sync_service.dart';
import 'package:tool_lab/tools/case_log/case_log_db_helper.dart';
import 'package:tool_lab/tools/case_log/config.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';

/// Record ids carry a kind prefix (`c_`, `e_`, `a_`) so cases, entries and
/// attachment blobs share one sync namespace.
class CaseLogSyncDelegate with DefaultSyncDelegate implements SyncDelegate {
  static const Map<CaseLogRecordKind, String> _prefixes = {
    CaseLogRecordKind.caseRecord: 'c_',
    CaseLogRecordKind.entry: 'e_',
    CaseLogRecordKind.attachment: 'a_',
  };

  final CaseLogDbHelper _db = CaseLogDbHelper.instance;

  @override
  String get toolId => CaseLogTool.config.id;

  @override
  int get syncPullBatchSize => 10;

  @override
  Duration get syncRequestTimeout => const Duration(seconds: 90);

  static String recordId(CaseLogRecordKind kind, String shortId) =>
      '${_prefixes[kind]}$shortId';

  static (CaseLogRecordKind, String)? parseId(String id) {
    for (final entry in _prefixes.entries) {
      if (id.startsWith(entry.value)) {
        return (entry.key, id.substring(entry.value.length));
      }
    }
    return null;
  }

  @override
  Future<List<Map<String, dynamic>>> getLocalSyncRecords() async => [
    for (final r in await _db.getSyncRecords())
      {
        'id': recordId(r.kind, r.shortId),
        'updatedAt': r.updatedAt,
        'deleted': r.deleted,
      },
  ];

  @override
  Future<Map<String, dynamic>?> getLocalRecordData(String id) async {
    final parsed = parseId(id);
    if (parsed == null) return null;
    final (kind, shortId) = parsed;
    switch (kind) {
      case CaseLogRecordKind.caseRecord:
        final record = await _db.getCase(shortId);
        return record == null || record.deleted ? null : record.toJson();
      case CaseLogRecordKind.entry:
        final entry = await _db.getEntry(shortId);
        return entry == null || entry.deleted ? null : entry.toJson();
      case CaseLogRecordKind.attachment:
        final meta = await _db.getAttachment(shortId);
        final data = await _db.getAttachmentData(shortId);
        if (meta == null || data == null) return null;
        return {
          'caseId': meta.caseId,
          'entryId': meta.entryId,
          'name': meta.name,
          'mimeType': meta.mimeType,
          'createdAt': meta.createdAt,
          'data': {
            '__type': 'blob',
            'mimeType': meta.mimeType,
            'data': base64Encode(data),
          },
          if (meta.thumbnail != null)
            'thumbnail': {
              '__type': 'blob',
              'mimeType': 'image/jpeg',
              'data': base64Encode(meta.thumbnail!),
            },
        };
    }
  }

  @override
  Future<void> savePulledRecord({
    required String id,
    required Map<String, dynamic> data,
    required int updatedAt,
    required bool deleted,
  }) async {
    final parsed = parseId(id);
    if (parsed == null) return;
    final (kind, shortId) = parsed;
    if (deleted) {
      await _db.markPulledDeleted(kind, shortId, updatedAt);
      return;
    }
    switch (kind) {
      case CaseLogRecordKind.caseRecord:
        await _db.upsertCase(
          CaseRecord.fromJson(shortId, data, updatedAt: updatedAt),
          synced: true,
        );
      case CaseLogRecordKind.entry:
        await _db.upsertEntry(
          CaseEntry.fromJson(shortId, data, updatedAt: updatedAt),
          synced: true,
        );
      case CaseLogRecordKind.attachment:
        final bytes = _decodeBlob(data['data']);
        if (bytes == null) return;
        await _db.insertAttachment(
          shortId: shortId,
          caseId: data['caseId'] as String? ?? '',
          entryId: data['entryId'] as String?,
          name: data['name'] as String? ?? 'file',
          mimeType: data['mimeType'] as String? ?? 'application/octet-stream',
          data: bytes,
          thumbnail: _decodeBlob(data['thumbnail']),
          createdAt: data['createdAt'] as int? ?? updatedAt,
          updatedAt: updatedAt,
          synced: true,
        );
    }
  }

  static Uint8List? _decodeBlob(Object? value) {
    if (value is String && value.isNotEmpty) {
      try {
        return base64Decode(value);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  @override
  Future<void> finalizeLocalSync(String id, bool wasDeleted) async {
    final parsed = parseId(id);
    if (parsed == null) return;
    await _db.finalizeSync(parsed.$1, parsed.$2, wasDeleted);
  }
}
