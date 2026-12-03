import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;
import 'package:tool_lab/helpers/debug_log.dart';
import 'package:tool_lab/providers/app_state.dart';
import 'package:tool_lab/tools/case_log/case_log_db_helper.dart';
import 'package:tool_lab/tools/case_log/case_log_import.dart';
import 'package:tool_lab/tools/case_log/case_log_sync_delegate.dart';
import 'package:tool_lab/tools/case_log/config.dart';
import 'package:tool_lab/tools/case_log/models/case_attachment.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';

enum CaseLogFilter { all, active, actionNeeded, waiting, deadline, closed }

class CaseLogState extends ChangeNotifier {
  static const int maxAttachmentBytes = 25 * 1024 * 1024;

  final CaseLogDbHelper _db = CaseLogDbHelper.instance;

  List<CaseRecord> _cases = [];
  Map<String, List<CaseEntry>> _entriesByCase = {};
  Map<String, List<CaseAttachment>> _attachmentsByCase = {};

  bool _loaded = false;
  bool _loading = false;
  bool _syncing = false;
  String? _selectedCaseId;
  CaseLogFilter _filter = CaseLogFilter.active;
  String _query = '';
  bool _newestFirst = true;
  bool _disposed = false;
  int _detailRevision = 0;

  Timer? _syncDebounce;
  AppState? _syncHost;

  bool get loaded => _loaded;
  bool get loading => _loading;
  bool get syncing => _syncing;
  String? get selectedCaseId => _selectedCaseId;
  CaseLogFilter get filter => _filter;
  String get query => _query;
  bool get newestFirst => _newestFirst;
  int get detailRevision => _detailRevision;

  List<CaseRecord> get allCases => List.unmodifiable(_cases);

  CaseRecord? caseById(String? id) {
    if (id == null) return null;
    for (final c in _cases) {
      if (c.shortId == id) return c;
    }
    return null;
  }

  List<CaseEntry> entriesFor(String caseId, {bool? newestFirst}) {
    final list = _entriesByCase[caseId];
    if (list == null || list.isEmpty) return const [];
    final desc = newestFirst ?? _newestFirst;
    final copy = [...list]
      ..sort(
        (a, b) => desc
            ? b.occurredAt.compareTo(a.occurredAt)
            : a.occurredAt.compareTo(b.occurredAt),
      );
    return copy;
  }

  List<CaseAttachment> attachmentsForCase(String caseId) =>
      List.unmodifiable(_attachmentsByCase[caseId] ?? const []);

  List<CaseAttachment> attachmentsForEntry(String caseId, String entryId) => [
    for (final a in _attachmentsByCase[caseId] ?? const <CaseAttachment>[])
      if (a.entryId == entryId) a,
  ];

  List<CaseAttachment> unattachedCaseFiles(String caseId) => [
    for (final a in _attachmentsByCase[caseId] ?? const <CaseAttachment>[])
      if (a.entryId == null) a,
  ];

  int entryCount(String caseId) => _entriesByCase[caseId]?.length ?? 0;

  CaseEntry? latestEntry(String caseId) {
    final list = _entriesByCase[caseId];
    if (list == null || list.isEmpty) return null;
    return list.reduce((a, b) => a.occurredAt >= b.occurredAt ? a : b);
  }

  List<CaseRecord> get filteredCases {
    final q = _query.trim().toLowerCase();
    final now = DateTime.now();
    final result = <CaseRecord>[];
    for (final c in _cases) {
      if (!_matchesFilter(c)) continue;
      if (q.isNotEmpty && !_matchesQuery(c, q)) continue;
      result.add(c);
    }
    // Sort: active cases first by urgency (overdue/deadline -> actionNeeded -> waiting -> closed), then latest activity.
    final ranks = <String, int>{
      for (final c in result) c.shortId: _sortRank(c, now),
    };
    final activities = <String, int>{
      for (final c in result) c.shortId: _lastActivityAt(c),
    };
    result.sort((a, b) {
      final aRank = ranks[a.shortId]!;
      final bRank = ranks[b.shortId]!;
      if (aRank != bRank) return aRank.compareTo(bRank);
      return activities[b.shortId]!.compareTo(activities[a.shortId]!);
    });
    return result;
  }

  int _sortRank(CaseRecord c, DateTime now) {
    if (c.isClosed) return 4;
    if (c.isOverdue(now)) return 0;
    return switch (c.status) {
      CaseStatus.deadline => 1,
      CaseStatus.actionNeeded => 2,
      CaseStatus.waiting => 3,
      CaseStatus.closed => 4,
    };
  }

  int _lastActivityAt(CaseRecord c) {
    final latest = latestEntry(c.shortId)?.occurredAt ?? 0;
    return latest > c.updatedAt ? latest : c.updatedAt;
  }

  bool _matchesFilter(CaseRecord c) => switch (_filter) {
    CaseLogFilter.all => true,
    CaseLogFilter.active => !c.isClosed,
    CaseLogFilter.actionNeeded => c.status == CaseStatus.actionNeeded,
    CaseLogFilter.waiting => c.status == CaseStatus.waiting,
    CaseLogFilter.deadline => c.status == CaseStatus.deadline,
    CaseLogFilter.closed => c.isClosed,
  };

  bool _matchesQuery(CaseRecord c, String q) {
    if (c.title.toLowerCase().contains(q) ||
        c.counterparty.toLowerCase().contains(q) ||
        c.reference.toLowerCase().contains(q) ||
        c.summary.toLowerCase().contains(q) ||
        c.nextStep.toLowerCase().contains(q) ||
        c.tags.any((t) => t.toLowerCase().contains(q))) {
      return true;
    }
    final entries = _entriesByCase[c.shortId];
    if (entries != null) {
      for (final e in entries) {
        if (e.title.toLowerCase().contains(q) ||
            e.body.toLowerCase().contains(q) ||
            e.participants.any((p) => p.toLowerCase().contains(q))) {
          return true;
        }
      }
    }
    final attachments = _attachmentsByCase[c.shortId];
    if (attachments != null) {
      for (final a in attachments) {
        if (a.name.toLowerCase().contains(q)) return true;
      }
    }
    return false;
  }

  void attachSyncHost(AppState appState) {
    _syncHost = appState;
  }

  Future<void> load({bool force = false}) async {
    if (_loading) return;
    if (_loaded && !force) return;
    _loading = true;
    notifyListeners();
    try {
      await _reloadFromDb();
      _loaded = true;
    } catch (e) {
      errorLog('[CaseLogState] load failed: $e');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> _reloadFromDb() async {
    final results = await Future.wait([
      _db.getCases(),
      _db.getEntries(),
      _db.getAttachments(),
    ]);
    _cases = results[0] as List<CaseRecord>;
    final entries = results[1] as List<CaseEntry>;
    final attachments = results[2] as List<CaseAttachment>;

    final entryMap = <String, List<CaseEntry>>{};
    for (final e in entries) {
      (entryMap[e.caseId] ??= []).add(e);
    }
    _entriesByCase = entryMap;

    final attMap = <String, List<CaseAttachment>>{};
    for (final a in attachments) {
      (attMap[a.caseId] ??= []).add(a);
    }
    _attachmentsByCase = attMap;

    if (_selectedCaseId != null && caseById(_selectedCaseId) == null) {
      _selectedCaseId = null;
    }
    _detailRevision++;
  }

  void release() {
    final pendingHost = _syncDebounce?.isActive == true ? _syncHost : null;
    _syncDebounce?.cancel();
    _syncDebounce = null;
    _cases = [];
    _entriesByCase = {};
    _attachmentsByCase = {};
    _selectedCaseId = null;
    _query = '';
    _loaded = false;
    _syncHost = null;
    _detailRevision++;
    notifyListeners();
    if (pendingHost != null) {
      unawaited(syncNow(pendingHost, quiet: true));
    }
  }

  void selectCase(String? id) {
    if (_selectedCaseId == id) return;
    _selectedCaseId = id;
    notifyListeners();
  }

  void setFilter(CaseLogFilter value) {
    if (_filter == value) return;
    _filter = value;
    notifyListeners();
  }

  void setQuery(String value) {
    if (_query == value) return;
    _query = value;
    notifyListeners();
  }

  void toggleSortOrder() {
    _newestFirst = !_newestFirst;
    _detailRevision++;
    notifyListeners();
  }

  Future<CaseRecord> createCase({
    required String title,
    List<String> contacts = const [],
    String reference = '',
    CaseStatus status = CaseStatus.actionNeeded,
    String summary = '',
    String nextStep = '',
    int? deadlineAt,
    String? linkedTodoId,
    List<String> tags = const [],
  }) async {
    if (!_loaded) await load();
    final now = DateTime.now().millisecondsSinceEpoch;
    final cleanContacts = _cleanList(contacts);
    final cleanTags = _cleanList(tags);
    final record = CaseRecord(
      shortId: _db.generateShortId(),
      title: title.trim(),
      contacts: cleanContacts,
      reference: reference.trim(),
      status: status,
      summary: summary.trim(),
      nextStep: nextStep.trim(),
      deadlineAt: deadlineAt,
      linkedTodoId: linkedTodoId,
      tags: cleanTags,
      createdAt: now,
      updatedAt: now,
    );
    await _db.upsertCase(record);
    _cases.insert(0, record);
    _selectedCaseId = record.shortId;
    _detailRevision++;
    notifyListeners();
    _scheduleSync();
    return record;
  }

  Future<CaseRecord> importCase(CaseImportResult parsed) async {
    if (!_loaded) await load();
    final now = DateTime.now().millisecondsSinceEpoch;
    final caseId = _db.generateShortId();
    final record = CaseRecord(
      shortId: caseId,
      title: parsed.title.trim(),
      contacts: _cleanList(parsed.contacts),
      reference: parsed.reference.trim(),
      status: parsed.status,
      summary: parsed.summary.trim(),
      nextStep: parsed.nextStep.trim(),
      deadlineAt: parsed.deadlineAt,
      tags: _cleanList(parsed.tags),
      createdAt: now,
      updatedAt: now,
    );
    final entries = [
      for (final e in parsed.entries)
        CaseEntry(
          shortId: _db.generateShortId(),
          caseId: caseId,
          occurredAt: e.occurredAt,
          direction: e.direction,
          channel: e.channel,
          title: e.title.trim(),
          body: e.body.trim(),
          participants: _cleanList(e.participants),
          createdAt: now,
          updatedAt: now,
        ),
    ];
    await _db.insertCaseWithEntries(record, entries);
    _cases.insert(0, record);
    if (entries.isNotEmpty) {
      _entriesByCase[caseId] = entries;
    }
    _selectedCaseId = caseId;
    _detailRevision++;
    notifyListeners();
    _scheduleSync();
    return record;
  }

  Future<({CaseRecord record, int addedCount, int skippedCount})?>
  appendToCase({
    required String caseId,
    required CaseImportResult parsed,
    bool updateSummary = true,
    bool updateMetadata = true,
  }) async {
    if (!_loaded) await load();
    final existing = caseById(caseId);
    if (existing == null) return null;

    final existingEntries = _entriesByCase[caseId] ?? const <CaseEntry>[];
    final dedup = CaseLogImport.deduplicateEntries(
      parsed.entries,
      existingEntries,
    );

    final now = DateTime.now().millisecondsSinceEpoch;
    final mergedContacts = updateMetadata && parsed.contacts.isNotEmpty
        ? _cleanList([...existing.contacts, ...parsed.contacts])
        : existing.contacts;
    final mergedTags = updateMetadata && parsed.tags.isNotEmpty
        ? _cleanList([...existing.tags, ...parsed.tags])
        : existing.tags;

    final updated = existing.copyWith(
      contacts: mergedContacts,
      reference: updateMetadata && parsed.hasReference
          ? parsed.reference.trim()
          : existing.reference,
      status: updateMetadata && parsed.hasStatus
          ? parsed.status
          : existing.status,
      summary: updateSummary && parsed.hasSummary
          ? parsed.summary.trim()
          : existing.summary,
      nextStep: updateMetadata && parsed.hasNextStep
          ? parsed.nextStep.trim()
          : existing.nextStep,
      deadlineAt: updateMetadata && parsed.hasDeadline
          ? () => parsed.deadlineAt
          : null,
      tags: mergedTags,
      updatedAt: now,
    );

    final newEntries = [
      for (final e in dedup.added)
        CaseEntry(
          shortId: _db.generateShortId(),
          caseId: caseId,
          occurredAt: e.occurredAt,
          direction: e.direction,
          channel: e.channel,
          title: e.title.trim(),
          body: e.body.trim(),
          participants: _cleanList(e.participants),
          createdAt: now,
          updatedAt: now,
        ),
    ];

    await _db.insertCaseWithEntries(updated, newEntries);
    final idx = _cases.indexWhere((c) => c.shortId == caseId);
    if (idx >= 0) {
      _cases[idx] = updated;
    } else {
      _cases.insert(0, updated);
    }
    if (newEntries.isNotEmpty) {
      (_entriesByCase[caseId] ??= []).addAll(newEntries);
    }
    _detailRevision++;
    notifyListeners();
    _scheduleSync();
    return (
      record: updated,
      addedCount: newEntries.length,
      skippedCount: dedup.skipped,
    );
  }

  static List<String> _cleanList(List<String> values) {
    final out = <String>[];
    for (final v in values) {
      final clean = v.trim();
      if (clean.isNotEmpty && !out.contains(clean)) out.add(clean);
    }
    return out;
  }

  Future<void> updateCase(CaseRecord updated) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final record = updated.copyWith(updatedAt: now);
    await _db.upsertCase(record);
    final i = _cases.indexWhere((c) => c.shortId == record.shortId);
    if (i >= 0) {
      _cases[i] = record;
    } else {
      _cases.insert(0, record);
    }
    _detailRevision++;
    notifyListeners();
    _scheduleSync();
  }

  Future<void> setStatus(CaseRecord record, CaseStatus status) =>
      updateCase(record.copyWith(status: status));

  Future<void> setLinkedTodoId(CaseRecord record, String? todoId) =>
      updateCase(record.copyWith(linkedTodoId: () => todoId));

  Future<void> deleteCase(String caseId) async {
    await _db.softDeleteCaseCascade(caseId);

    _cases.removeWhere((c) => c.shortId == caseId);
    _entriesByCase.remove(caseId);
    _attachmentsByCase.remove(caseId);
    if (_selectedCaseId == caseId) _selectedCaseId = null;
    _detailRevision++;
    notifyListeners();
    _scheduleSync();
  }

  Future<CaseEntry> addEntry({
    required String caseId,
    required int occurredAt,
    required CaseEntryDirection direction,
    required CaseEntryChannel channel,
    required String title,
    String body = '',
    List<String> participants = const [],
  }) async {
    if (!_loaded) await load();
    final now = DateTime.now().millisecondsSinceEpoch;
    final cleanParticipants = [
      for (final p in participants)
        if (p.trim().isNotEmpty) p.trim(),
    ];
    final entry = CaseEntry(
      shortId: _db.generateShortId(),
      caseId: caseId,
      occurredAt: occurredAt,
      direction: direction,
      channel: channel,
      title: title.trim(),
      body: body.trim(),
      participants: cleanParticipants,
      createdAt: now,
      updatedAt: now,
    );
    await _db.upsertEntry(entry);
    (_entriesByCase[caseId] ??= []).add(entry);
    final parent = caseById(caseId);
    if (parent != null) {
      final touched = parent.copyWith(updatedAt: now);
      await _db.upsertCase(touched);
      final idx = _cases.indexWhere((c) => c.shortId == caseId);
      if (idx >= 0) _cases[idx] = touched;
    }
    _detailRevision++;
    notifyListeners();
    _scheduleSync();
    return entry;
  }

  Future<void> updateEntry(CaseEntry updated) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final entry = updated.copyWith(updatedAt: now);
    await _db.upsertEntry(entry);
    final list = _entriesByCase[entry.caseId];
    if (list != null) {
      final i = list.indexWhere((e) => e.shortId == entry.shortId);
      if (i >= 0) {
        list[i] = entry;
      } else {
        list.add(entry);
      }
    } else {
      _entriesByCase[entry.caseId] = [entry];
    }
    _detailRevision++;
    notifyListeners();
    _scheduleSync();
  }

  Future<void> deleteEntry(CaseEntry entry) async {
    await _db.softDeleteEntryCascade(entry.shortId);
    _attachmentsByCase[entry.caseId]?.removeWhere(
      (x) => x.entryId == entry.shortId,
    );
    _entriesByCase[entry.caseId]?.removeWhere(
      (e) => e.shortId == entry.shortId,
    );
    _detailRevision++;
    notifyListeners();
    _scheduleSync();
  }

  Future<CaseAttachment?> addAttachment({
    required String caseId,
    String? entryId,
    required String name,
    required String mimeType,
    required Uint8List data,
  }) async {
    if (data.length > maxAttachmentBytes) return null;
    final now = DateTime.now().millisecondsSinceEpoch;
    final shortId = _db.generateShortId();
    final thumb = mimeType.startsWith('image/')
        ? await compute(_makeThumbnail, data)
        : null;
    await _db.insertAttachment(
      shortId: shortId,
      caseId: caseId,
      entryId: entryId,
      name: name,
      mimeType: mimeType,
      data: data,
      thumbnail: thumb,
      createdAt: now,
      updatedAt: now,
    );
    final att = CaseAttachment(
      shortId: shortId,
      caseId: caseId,
      entryId: entryId,
      name: name,
      mimeType: mimeType,
      size: data.length,
      thumbnail: thumb,
      createdAt: now,
      updatedAt: now,
    );
    (_attachmentsByCase[caseId] ??= []).add(att);
    _detailRevision++;
    notifyListeners();
    _scheduleSync();
    return att;
  }

  Future<Uint8List?> loadAttachmentData(String attachmentId) =>
      _db.getAttachmentData(attachmentId);

  Future<void> deleteAttachment(CaseAttachment attachment) async {
    await _db.softDelete(CaseLogRecordKind.attachment, attachment.shortId);
    _attachmentsByCase[attachment.caseId]?.removeWhere(
      (a) => a.shortId == attachment.shortId,
    );
    _detailRevision++;
    notifyListeners();
    _scheduleSync();
  }

  void _scheduleSync() {
    final host = _syncHost;
    if (host == null) return;
    _syncDebounce?.cancel();
    _syncDebounce = Timer(const Duration(seconds: 4), () {
      unawaited(syncNow(host, quiet: true));
    });
  }

  /// Syncs Case Log records through [AppState.syncWithBackend].
  /// Returns an error message on failure, or `null` on success/skip.
  Future<String?> syncNow(AppState appState, {bool quiet = false}) async {
    if (_syncing) return null;
    if (!appState.syncsTool(CaseLogTool.config.id)) {
      return null;
    }
    _syncing = true;
    if (!quiet) notifyListeners();
    try {
      final result = await appState.syncWithBackend([CaseLogSyncDelegate()]);
      if (result != null && _loaded) {
        await _reloadFromDb();
      }
      return null;
    } catch (e) {
      errorLog('[CaseLogState] sync failed: $e');
      return e.toString();
    } finally {
      _syncing = false;
      notifyListeners();
    }
  }

  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _syncDebounce?.cancel();
    super.dispose();
  }
}

Uint8List? _makeThumbnail(Uint8List bytes) {
  try {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) return null;
    final resized = decoded.width > 320 || decoded.height > 320
        ? img.copyResize(
            decoded,
            width: decoded.width >= decoded.height ? 320 : null,
            height: decoded.height > decoded.width ? 320 : null,
          )
        : decoded;
    return Uint8List.fromList(img.encodeJpg(resized, quality: 75));
  } catch (_) {
    return null;
  }
}
