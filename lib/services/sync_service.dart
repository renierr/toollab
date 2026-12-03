import 'dart:convert';
import 'dart:math';
import 'package:tool_lab/helpers/debug_log.dart';
import 'package:http/http.dart' as http;
import 'app_http_client.dart';
import 'database_service.dart';

/// Interface for individual tool databases/stores to integrate with the sync engine.
abstract class SyncDelegate {
  String get toolId;

  Future<List<Map<String, dynamic>>> getLocalSyncRecords();

  Future<List<Map<String, dynamic>>> getLocalSyncRecordsByIds(List<String> ids);

  Future<List<Map<String, dynamic>>> getLocalPendingSyncRecords();

  Future<String?> getSyncCursor(String syncId);

  Future<void> saveSyncCursor(String syncId, String cursor);

  Future<Map<String, dynamic>?> getLocalRecordData(String id);

  Future<void> savePulledRecord({
    required String id,
    required Map<String, dynamic> data,
    required int updatedAt,
    required bool deleted,
  });

  Future<void> finalizeLocalSync(String id, bool wasDeleted);

  /// Records per pull request. Tools whose records carry large blobs lower it
  /// so one response stays within memory and [syncRequestTimeout].
  int get syncPullBatchSize;

  /// Timeout of a single pull or push request.
  Duration get syncRequestTimeout;

  /// False when the tool has no keys to encrypt its records yet; the sync run
  /// skips it instead of uploading plaintext or failing every other tool.
  Future<bool> isReadyToSync();

  /// Runs after the backend sync, for tools that also push their records into
  /// Health Connect. Device-local and independent of the backend, so it runs
  /// even when the tool takes no part in sync.
  Future<void> publishToHealthConnect();
}

abstract interface class VerifiedSyncDelegate {
  Future<void> verifiedRemoteRecords(Map<String, int> records);
}

abstract interface class SyncPreflightDelegate {
  Future<void> verifyRemotePayloads(Map<String, Map<String, dynamic>> records);
}

abstract interface class SyncSessionGuard {
  void beginSyncSession();
  bool get syncSessionValid;
}

abstract interface class SyncWorkflowDelegate {
  Future<Map<String, int>> runSyncWorkflow(String baseUrl, String userId);
}

abstract interface class SyncControlRecordDelegate {
  bool isSyncControlRecord(String id);

  /// Re-verified before every push, so a password rotated by another device
  /// after preflight stops this run instead of mixing passwords on the server.
  List<String> get controlRecordIds;
}

class SyncPasswordMismatchException implements Exception {
  const SyncPasswordMismatchException();

  @override
  String toString() => 'Sync password does not match the backend data.';
}

class SyncUnsupportedPayloadException implements Exception {
  const SyncUnsupportedPayloadException();

  @override
  String toString() => 'Unsupported encrypted sync data format.';
}

class SyncFailures implements Exception {
  const SyncFailures(this.failures);

  final Map<String, Object> failures;

  @override
  String toString() =>
      failures.entries.map((e) => '${e.key}: ${e.value}').join('; ');
}

abstract interface class RemoteOnlySyncDelegate {
  /// Ids of [candidates] (id -> server version) the device keeps on the server
  /// only; they are left out of the pull.
  Future<Set<String>> keepRemote(
    Map<String, int> candidates,
    Future<Map<String, Map<String, dynamic>>> Function(List<String> ids) pull,
  );
}

mixin DefaultSyncDelegate implements SyncDelegate {
  @override
  Future<List<Map<String, dynamic>>> getLocalSyncRecordsByIds(
    List<String> ids,
  ) async => (await getLocalSyncRecords())
      .where((record) => ids.contains(record['id']))
      .toList();

  @override
  Future<List<Map<String, dynamic>>> getLocalPendingSyncRecords() async =>
      getLocalSyncRecords();

  @override
  Future<String?> getSyncCursor(String syncId) async => null;

  @override
  Future<void> saveSyncCursor(String syncId, String cursor) async {}

  @override
  int get syncPullBatchSize => SyncService._syncBatchSize;

  @override
  Duration get syncRequestTimeout => const Duration(seconds: 10);

  @override
  Future<bool> isReadyToSync() async => true;

  @override
  Future<void> publishToHealthConnect() async {}
}

/// What the backend stores for one tool namespace. [toolId] is the server-side
/// namespace, so it carries the `-<userId>` suffix when one is configured.
class SyncToolStats {
  final String toolId;
  final int records;
  final int deleted;
  final int dataBytes;
  final int binaryRecords;
  final int binaryBytes;
  final int? lastUpdatedAt;

  const SyncToolStats({
    required this.toolId,
    required this.records,
    required this.deleted,
    required this.dataBytes,
    required this.binaryRecords,
    required this.binaryBytes,
    this.lastUpdatedAt,
  });

  int get totalBytes => dataBytes + binaryBytes;

  factory SyncToolStats.fromJson(Map<String, dynamic> json) => SyncToolStats(
    toolId: json['toolId'] as String? ?? '',
    records: (json['records'] as num?)?.toInt() ?? 0,
    deleted: (json['deleted'] as num?)?.toInt() ?? 0,
    dataBytes: (json['dataBytes'] as num?)?.toInt() ?? 0,
    binaryRecords: (json['binaryRecords'] as num?)?.toInt() ?? 0,
    binaryBytes: (json['binaryBytes'] as num?)?.toInt() ?? 0,
    lastUpdatedAt: (json['lastUpdatedAt'] as num?)?.toInt(),
  );
}

class SyncStats {
  final List<SyncToolStats> tools;

  const SyncStats({required this.tools});

  int get records => tools.fold(0, (sum, t) => sum + t.records);
  int get deleted => tools.fold(0, (sum, t) => sum + t.deleted);
  int get dataBytes => tools.fold(0, (sum, t) => sum + t.dataBytes);
  int get binaryBytes => tools.fold(0, (sum, t) => sum + t.binaryBytes);
  int get binaryRecords => tools.fold(0, (sum, t) => sum + t.binaryRecords);
  int get totalBytes => dataBytes + binaryBytes;
}

class SyncService {
  static const String _logPrefix = '[SyncService]';
  static const _syncBatchSize = 500;

  /// Measured in JSON characters, not bytes, so multi-byte text inflates the
  /// real payload. Kept far below the backend's request ceiling to absorb that.
  static const _syncMaxPushChars = 4 * 1024 * 1024;

  static Future<http.Client> get _client => AppHttpClient.client;

  static Future<bool> isBackendAvailable(String baseUrl) async {
    try {
      final sanitizedUrl = baseUrl.endsWith('/')
          ? baseUrl.substring(0, baseUrl.length - 1)
          : baseUrl;
      final uri = Uri.parse('$sanitizedUrl/api/health');
      final client = await _client;
      final response = await client
          .get(uri)
          .timeout(const Duration(seconds: 4));
      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return body is Map && body['status'] == 'ok';
      }
      return false;
    } catch (e) {
      errorLog('$_logPrefix Backend check failed: $e');
      return false;
    }
  }

  /// Storage figures the backend reports per tool, or null when this server has
  /// no `/api/sync/stats` route. An older backend answers 404 there, and that is
  /// a missing feature rather than a failure, so it must not read as an error.
  /// Transport problems still throw - those the user can act on.
  static Future<SyncStats?> fetchStats(String baseUrl) async {
    final sanitizedUrl = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final client = await _client;
    final response = await client
        .get(Uri.parse('$sanitizedUrl/api/sync/stats'))
        .timeout(const Duration(seconds: 10));

    if (response.statusCode == 404) return null;
    if (response.statusCode != 200) {
      throw Exception('Failed to fetch sync stats: ${_serverError(response)}');
    }

    final Map<String, dynamic> json = jsonDecode(response.body);
    // A server that routed /stats onto its /:toolId handler answers 200 with a
    // record list instead, which is the same "no such route" case.
    if (json['success'] != true || json['tools'] is! List) return null;

    return SyncStats(
      tools: (json['tools'] as List<dynamic>)
          .whereType<Map<String, dynamic>>()
          .map(SyncToolStats.fromJson)
          .toList(),
    );
  }

  /// The backend answers a rejection with `{success: false, error: …}`, which
  /// says which limit was hit. Reporting the bare status code instead leaves a
  /// 413 indistinguishable between "too many records" and "payload too large".
  static String _serverError(http.Response response) {
    try {
      final body = jsonDecode(response.body);
      if (body is Map && body['error'] is String) {
        return '${response.statusCode} ${body['error']}';
      }
    } catch (_) {
      // Not JSON; the status code is all there is.
    }
    return '${response.statusCode}';
  }

  /// Recursively unwraps `{__type: 'blob', data: …}` Maps produced by the
  /// browser-toolkit backend, replacing them with the raw base64 data string.
  /// This ensures all [SyncDelegate]s receive plain data regardless of source.
  static Map<String, dynamic> _unwrapBlobData(Map<String, dynamic> data) {
    final result = <String, dynamic>{};
    for (final entry in data.entries) {
      final val = entry.value;
      if (val is Map<String, dynamic>) {
        if (val['__type'] == 'blob' && val['data'] is String) {
          result[entry.key] = val['data'];
        } else {
          result[entry.key] = _unwrapBlobData(val);
        }
      } else if (val is List) {
        result[entry.key] = val.map((e) {
          if (e is Map<String, dynamic>) {
            if (e['__type'] == 'blob' && e['data'] is String) return e['data'];
            return _unwrapBlobData(e);
          }
          return e;
        }).toList();
      } else {
        result[entry.key] = val;
      }
    }
    return result;
  }

  static Object? _globalSyncOwner;
  static bool? _globalSyncEnabled;

  /// Mirrors the active [AppState.syncEnabled] synchronously so direct callers
  /// of [SyncService] cannot bypass the global switch even mid-toggle.
  static void setGlobalSyncEnabled(Object owner, bool enabled) {
    _globalSyncOwner = owner;
    _globalSyncEnabled = enabled;
  }

  static void clearGlobalSyncEnabled(Object owner) {
    if (identical(_globalSyncOwner, owner)) {
      _globalSyncOwner = null;
      _globalSyncEnabled = null;
    }
  }

  static Future<void> _requireSyncAllowed(String toolId) async {
    final override = _globalSyncEnabled;
    if (override != null) {
      if (!override) {
        throw StateError('Global cloud sync is disabled');
      }
    } else {
      final stored = await DatabaseService.instance.getSetting(
        '_app',
        'sync_enabled',
      );
      if (stored == 'false' ||
          (stored != 'true' && DatabaseService.instance.dbPathOverride == null)) {
        throw StateError('Global cloud sync is disabled');
      }
    }
    final toolStored = await DatabaseService.instance.getSetting(
      toolId,
      DatabaseService.toolSyncEnabledKey,
    );
    if (!DatabaseService.isToolSyncEnabled(toolStored)) {
      throw StateError('Sync is disabled for $toolId');
    }
  }

  /// Fetches records by id outside a sync run, for data a device keeps on the
  /// server only. Blobs come back unwrapped, like in [SyncDelegate.savePulledRecord].
  static Future<Map<String, Map<String, dynamic>>> pullRecords({
    required String baseUrl,
    required String userId,
    required String toolId,
    required List<String> ids,
    Duration timeout = const Duration(seconds: 90),
  }) async {
    await _requireSyncAllowed(toolId);
    final sanitizedUrl = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;
    final namespace = userId.trim().isEmpty
        ? toolId
        : '$toolId-${userId.trim()}';
    final client = await _client;
    final response = await client
        .post(
          Uri.parse('$sanitizedUrl/api/sync/$namespace/pull'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'ids': ids}),
        )
        .timeout(timeout);
    if (response.statusCode != 200) {
      throw Exception('Failed to pull records: ${_serverError(response)}');
    }
    final Map<String, dynamic> json = jsonDecode(response.body);
    if (json['success'] != true) {
      throw Exception('Server returned success=false for pull request');
    }
    return {
      for (final r in json['records'] as List<dynamic>? ?? const [])
        if (r is Map<String, dynamic> && r['deleted'] != true)
          r['id'] as String: _unwrapBlobData(
            r['data'] as Map<String, dynamic>? ?? {},
          ),
    };
  }

  static Future<Map<String, int>> sync({
    required String baseUrl,
    required String userId,
    required SyncDelegate delegate,
    bool backendAlreadyChecked = false,
  }) async {
    await _requireSyncAllowed(delegate.toolId);
    if (!await delegate.isReadyToSync()) {
      throw StateError('Tool is not ready to sync');
    }
    if (delegate is SyncWorkflowDelegate) {
      return (delegate as SyncWorkflowDelegate).runSyncWorkflow(
        baseUrl,
        userId,
      );
    }
    if (delegate is SyncSessionGuard) {
      (delegate as SyncSessionGuard).beginSyncSession();
    }
    Future<void> requireReady() async {
      await _requireSyncAllowed(delegate.toolId);
      if (!await delegate.isReadyToSync() ||
          (delegate is SyncSessionGuard &&
              !(delegate as SyncSessionGuard).syncSessionValid)) {
        throw StateError('Tool is no longer ready to sync');
      }
    }

    final String sanitizedUrl = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;

    final String toolId = userId.trim().isEmpty
        ? delegate.toolId
        : '${delegate.toolId}-${userId.trim()}';

    int pulledCount = 0;
    int pushedCount = 0;
    int deletedCount = 0;

    if (!backendAlreadyChecked) {
      final available = await isBackendAvailable(sanitizedUrl);
      if (!available) {
        throw Exception('Backend server unreachable');
      }
    }

    final client = await _client;

    final httpTimeout = delegate.syncRequestTimeout;

    final metadataUri = Uri.parse('$sanitizedUrl/api/sync/$toolId/metadata');
    final cursor = await delegate.getSyncCursor(toolId);
    String? pageCursor = cursor;
    String? nextCursor;
    var fullMetadata = true;
    var hasMoreMetadata = false;
    var truncatedMetadata = false;
    final serverMetaList = <Map<String, dynamic>>[];
    do {
      await requireReady();
      final query = <String, String>{'limit': '$_syncBatchSize'};
      if (pageCursor != null) query['cursor'] = pageCursor;
      final metadataResponse = await client
          .get(metadataUri.replace(queryParameters: query))
          .timeout(httpTimeout);
      if (metadataResponse.statusCode != 200) {
        throw Exception(
          'Failed to fetch metadata from server: '
          '${_serverError(metadataResponse)}',
        );
      }
      final Map<String, dynamic> metadataJson = jsonDecode(
        metadataResponse.body,
      );
      if (metadataJson['success'] != true) {
        throw Exception('Server returned success=false for metadata');
      }
      serverMetaList.addAll(
        (metadataJson['records'] as List<dynamic>? ?? const [])
            .cast<Map<String, dynamic>>(),
      );
      fullMetadata = metadataJson['full'] as bool? ?? true;
      nextCursor = metadataJson['cursor'] as String?;
      hasMoreMetadata = metadataJson['hasMore'] as bool? ?? false;
      final advanced = metadataJson['nextCursor'] as String? ?? nextCursor;
      // A server reporting hasMore without advancing the cursor would re-fetch
      // the same page forever and grow serverMetaList without bound.
      if (hasMoreMetadata && (advanced == null || advanced == pageCursor)) {
        // Saving the cursor here would mark unseen records as already synced,
        // so the run stays incomplete and retries from the old cursor instead.
        truncatedMetadata = true;
        debugLog(
          '$_logPrefix Server reported more metadata without advancing the '
          'cursor; stopping pagination for $toolId',
        );
        break;
      }
      pageCursor = advanced;
    } while (hasMoreMetadata);

    final Map<String, _ServerMeta> serverMetaMap = {};
    for (final item in serverMetaList) {
      final id = item['id'] as String;
      serverMetaMap[id] = _ServerMeta(
        id: id,
        updatedAt: item['updatedAt'] as int? ?? 0,
        deleted: item['deleted'] as bool? ?? false,
      );
    }

    if (delegate is SyncPreflightDelegate) {
      if (!fullMetadata || truncatedMetadata) {
        throw StateError('Cannot verify incomplete sync metadata');
      }
      final ids = serverMetaMap.values
          .where((record) => !record.deleted)
          .map((record) => record.id)
          .toList();
      for (final batch in _batches(ids, delegate.syncPullBatchSize)) {
        await requireReady();
        final records = await pullRecords(
          baseUrl: baseUrl,
          userId: userId,
          toolId: delegate.toolId,
          ids: batch,
          timeout: httpTimeout,
        );
        if (records.length != batch.length ||
            !batch.every(records.containsKey)) {
          throw StateError('Cannot verify all remote sync records');
        }
        await (delegate as SyncPreflightDelegate).verifyRemotePayloads(records);
      }
    }

    if (delegate is SyncControlRecordDelegate) {
      if (delegate is! SyncPreflightDelegate) {
        throw StateError('Sync control records must be verified');
      }
      serverMetaMap.removeWhere(
        (id, _) =>
            (delegate as SyncControlRecordDelegate).isSyncControlRecord(id),
      );
    }

    final List<Map<String, dynamic>> localMetaList = fullMetadata
        ? await delegate.getLocalSyncRecords()
        : await delegate.getLocalSyncRecordsByIds(serverMetaMap.keys.toList());
    final pendingMetaList = fullMetadata
        ? const <Map<String, dynamic>>[]
        : await delegate.getLocalPendingSyncRecords();
    final Map<String, _LocalMeta> localMetaMap = {
      for (final item in [...localMetaList, ...pendingMetaList])
        item['id'] as String: _LocalMeta(
          id: item['id'] as String,
          updatedAt: item['updatedAt'] as int? ?? 0,
          deleted: item['deleted'] as bool? ?? false,
        ),
    };

    final List<String> toPullIds = [];
    final List<_LocalMeta> toPush = [];

    Future<void> verifyUnchangedRecords() async {
      if (delegate is! VerifiedSyncDelegate || truncatedMetadata) return;
      final verified = <String, int>{};
      for (final entry in serverMetaMap.entries) {
        final local = localMetaMap[entry.key];
        final remote = entry.value;
        if (local != null &&
            !local.deleted &&
            !remote.deleted &&
            local.updatedAt == remote.updatedAt) {
          verified[entry.key] = remote.updatedAt;
        }
      }
      await (delegate as VerifiedSyncDelegate).verifiedRemoteRecords(verified);
    }

    for (final sMeta in serverMetaMap.values) {
      final lMeta = localMetaMap[sMeta.id];

      if (sMeta.deleted) {
        // A stale server tombstone must not erase a record changed locally
        // after the deletion was written. The newer local record is pushed below.
        if (lMeta != null && sMeta.updatedAt >= lMeta.updatedAt) {
          await delegate.finalizeLocalSync(sMeta.id, true);
          deletedCount++;
        }
        continue;
      }

      if (lMeta == null || sMeta.updatedAt > lMeta.updatedAt) {
        toPullIds.add(sMeta.id);
      }
    }

    if (delegate is RemoteOnlySyncDelegate && toPullIds.isNotEmpty) {
      final kept = await (delegate as RemoteOnlySyncDelegate).keepRemote(
        {for (final id in toPullIds) id: serverMetaMap[id]!.updatedAt},
        (ids) => pullRecords(
          baseUrl: baseUrl,
          userId: userId,
          toolId: delegate.toolId,
          ids: ids,
          timeout: httpTimeout,
        ),
      );
      toPullIds.removeWhere(kept.contains);
    }

    final pushCandidates = fullMetadata
        ? localMetaMap.values
        : pendingMetaList.map(
            (item) => _LocalMeta(
              id: item['id'] as String,
              updatedAt: item['updatedAt'] as int? ?? 0,
              deleted: item['deleted'] as bool? ?? false,
            ),
          );
    // Only the metadata is collected here. Payloads are read per batch in
    // [_pushBatches] so a bulk import never holds every record in memory.
    for (final lMeta in pushCandidates) {
      final sMeta = serverMetaMap[lMeta.id];
      if (sMeta == null || lMeta.updatedAt > sMeta.updatedAt) {
        toPush.add(lMeta);
      }
    }

    if (toPullIds.isEmpty && toPush.isEmpty) {
      await verifyUnchangedRecords();
      if (nextCursor != null && !truncatedMetadata) {
        await delegate.saveSyncCursor(toolId, nextCursor);
      }
      return {
        'pulled': pulledCount,
        'pushed': pushedCount,
        'deleted': deletedCount,
      };
    }

    if (toPullIds.isNotEmpty) {
      final pullUri = Uri.parse('$sanitizedUrl/api/sync/$toolId/pull');
      for (final ids in _batches(toPullIds, delegate.syncPullBatchSize)) {
        await requireReady();
        final pullResponse = await client
            .post(
              pullUri,
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({'ids': ids}),
            )
            .timeout(httpTimeout);

        if (pullResponse.statusCode != 200) {
          throw Exception(
            'Failed to pull records from server: ${_serverError(pullResponse)}',
          );
        }

        final Map<String, dynamic> pullJson = jsonDecode(pullResponse.body);
        if (pullJson['success'] != true) {
          throw Exception('Server returned success=false for pull request');
        }
        // Applied per batch so the decoded payloads can be released before the
        // next page is fetched.
        for (final sRec
            in (pullJson['records'] as List<dynamic>? ?? const [])
                .cast<Map<String, dynamic>>()) {
          final String id = sRec['id'] as String;
          final bool serverDeleted = sRec['deleted'] as bool? ?? false;
          final int serverUpdatedAt = sRec['updatedAt'] as int? ?? 0;

          final lMeta = localMetaMap[id];

          if (serverDeleted) {
            if (lMeta != null) {
              await delegate.finalizeLocalSync(id, true);
              deletedCount++;
            }
            continue;
          }

          if (lMeta == null || serverUpdatedAt > lMeta.updatedAt) {
            final Map<String, dynamic> data = _unwrapBlobData(
              sRec['data'] as Map<String, dynamic>? ?? {},
            );
            await delegate.savePulledRecord(
              id: id,
              data: data,
              updatedAt: serverUpdatedAt,
              deleted: false,
            );
            pulledCount++;
          }
        }
      }
    }

    if (toPush.isNotEmpty) {
      final pushUri = Uri.parse('$sanitizedUrl/api/sync/$toolId');
      await for (final records in _pushBatches(delegate, toPush)) {
        await requireReady();
        if (delegate is SyncControlRecordDelegate) {
          final controls = await pullRecords(
            baseUrl: baseUrl,
            userId: userId,
            toolId: delegate.toolId,
            ids: (delegate as SyncControlRecordDelegate).controlRecordIds,
            timeout: httpTimeout,
          );
          await (delegate as SyncPreflightDelegate).verifyRemotePayloads(
            controls,
          );
          await requireReady();
        }
        final pushResponse = await client
            .post(
              pushUri,
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({'records': records}),
            )
            .timeout(httpTimeout);

        if (pushResponse.statusCode != 200) {
          throw Exception(
            'Failed to push records to server: ${_serverError(pushResponse)}',
          );
        }

        final Map<String, dynamic> pushJson = jsonDecode(pushResponse.body);
        if (pushJson['success'] != true) {
          throw Exception('Server returned success=false for push request');
        }

        for (final pushItem in records) {
          final String id = pushItem['id'] as String;
          final bool isDel = pushItem['deleted'] as bool;
          await delegate.finalizeLocalSync(id, isDel);
          pushedCount++;
        }
      }
    }

    if (nextCursor != null && !truncatedMetadata) {
      await delegate.saveSyncCursor(toolId, nextCursor);
    }
    await verifyUnchangedRecords();
    return {
      'pulled': pulledCount,
      'pushed': pushedCount,
      'deleted': deletedCount,
    };
  }

  /// Materializes push payloads one batch at a time, capping a batch by record
  /// count and by encoded size. Blob-carrying tools (chiptune, signatures,
  /// sketch board) blow past any request limit long before the count cap, and a
  /// rejected batch fails the whole sync. A record larger than the cap is sent
  /// on its own rather than dropped.
  static Stream<List<Map<String, dynamic>>> _pushBatches(
    SyncDelegate delegate,
    List<_LocalMeta> metas,
  ) async* {
    var batch = <Map<String, dynamic>>[];
    var batchSize = 0;

    for (final meta in metas) {
      final record = meta.deleted
          ? <String, dynamic>{
              'id': meta.id,
              'updatedAt': meta.updatedAt,
              'deleted': true,
            }
          : <String, dynamic>{
              'id': meta.id,
              'data': await delegate.getLocalRecordData(meta.id) ?? {},
              'updatedAt': meta.updatedAt,
              'deleted': false,
            };
      final size = jsonEncode(record).length;

      if (batch.isNotEmpty &&
          (batch.length >= _syncBatchSize ||
              batchSize + size > _syncMaxPushChars)) {
        yield batch;
        batch = <Map<String, dynamic>>[];
        batchSize = 0;
      }

      batch.add(record);
      batchSize += size;
    }

    if (batch.isNotEmpty) yield batch;
  }

  static Iterable<List<T>> _batches<T>(List<T> values, int size) sync* {
    for (var start = 0; start < values.length; start += size) {
      final end = min(start + size, values.length);
      yield values.sublist(start, end);
    }
  }
}

class _ServerMeta {
  final String id;
  final int updatedAt;
  final bool deleted;

  _ServerMeta({
    required this.id,
    required this.updatedAt,
    required this.deleted,
  });
}

class _LocalMeta {
  final String id;
  final int updatedAt;
  final bool deleted;

  _LocalMeta({
    required this.id,
    required this.updatedAt,
    required this.deleted,
  });
}
