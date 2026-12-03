import 'dart:convert';

enum CaseStatus {
  actionNeeded,
  waiting,
  deadline,
  closed;

  static CaseStatus fromName(String? raw) => values.firstWhere(
    (s) => s.name == raw,
    orElse: () => CaseStatus.actionNeeded,
  );
}

class CaseRecord {
  final String shortId;
  final String title;
  final List<String> contacts;
  final String reference;
  final CaseStatus status;
  final String summary;
  final String nextStep;
  final int? deadlineAt;
  final String? linkedTodoId;
  final List<String> tags;
  final int createdAt;
  final int updatedAt;
  final bool deleted;

  const CaseRecord({
    required this.shortId,
    required this.title,
    this.contacts = const [],
    this.reference = '',
    this.status = CaseStatus.actionNeeded,
    this.summary = '',
    this.nextStep = '',
    this.deadlineAt,
    this.linkedTodoId,
    this.tags = const [],
    required this.createdAt,
    required this.updatedAt,
    this.deleted = false,
  });

  String get counterparty => contacts.join(', ');

  DateTime? get deadline => deadlineAt == null
      ? null
      : DateTime.fromMillisecondsSinceEpoch(deadlineAt!);

  bool get isClosed => status == CaseStatus.closed;

  bool isOverdue(DateTime now) {
    final d = deadline;
    if (d == null || isClosed) return false;
    final today = DateTime(now.year, now.month, now.day);
    return d.isBefore(today);
  }

  factory CaseRecord.fromMap(Map<String, Object?> map) {
    final parsed = _decodeStringList(map['contacts'] as String?);
    final legacy = (map['counterparty'] as String? ?? '').trim();
    return CaseRecord(
      shortId: map['short_id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      contacts: parsed.isNotEmpty
          ? parsed
          : (legacy.isNotEmpty ? [legacy] : const []),
      reference: map['reference'] as String? ?? '',
      status: CaseStatus.fromName(map['status'] as String?),
      summary: map['summary'] as String? ?? '',
      nextStep: map['next_step'] as String? ?? '',
      deadlineAt: map['deadline_at'] as int?,
      linkedTodoId: map['linked_todo_id'] as String?,
      tags: _decodeStringList(map['tags'] as String?),
      createdAt: map['created_at'] as int? ?? 0,
      updatedAt: map['updated_at'] as int? ?? 0,
      deleted: (map['deleted'] as int? ?? 0) == 1,
    );
  }

  factory CaseRecord.fromJson(
    String shortId,
    Map<String, dynamic> json, {
    required int updatedAt,
    bool deleted = false,
  }) {
    final parsed = [
      for (final c in json['contacts'] as List? ?? const [])
        if (c is String && c.trim().isNotEmpty) c.trim(),
    ];
    final legacy = (json['counterparty'] as String? ?? '').trim();
    return CaseRecord(
      shortId: shortId,
      title: json['title'] as String? ?? '',
      contacts: parsed.isNotEmpty
          ? parsed
          : (legacy.isNotEmpty ? [legacy] : const []),
      reference: json['reference'] as String? ?? '',
      status: CaseStatus.fromName(json['status'] as String?),
      summary: json['summary'] as String? ?? '',
      nextStep: json['nextStep'] as String? ?? '',
      deadlineAt: json['deadlineAt'] as int?,
      linkedTodoId: json['linkedTodoId'] as String?,
      tags: [
        for (final t in json['tags'] as List? ?? const [])
          if (t is String) t,
      ],
      createdAt: json['createdAt'] as int? ?? updatedAt,
      updatedAt: updatedAt,
      deleted: deleted,
    );
  }

  static List<String> _decodeStringList(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return [
        for (final t in decoded)
          if (t is String && t.trim().isNotEmpty) t.trim(),
      ];
    } catch (_) {
      return const [];
    }
  }

  Map<String, Object?> toRow() => {
    'short_id': shortId,
    'title': title,
    'counterparty': counterparty,
    'contacts': jsonEncode(contacts),
    'reference': reference,
    'status': status.name,
    'summary': summary,
    'next_step': nextStep,
    'deadline_at': deadlineAt,
    'linked_todo_id': linkedTodoId,
    'tags': jsonEncode(tags),
    'created_at': createdAt,
    'updated_at': updatedAt,
    'deleted': deleted ? 1 : 0,
  };

  Map<String, dynamic> toJson() => {
    'title': title,
    'counterparty': counterparty,
    'contacts': contacts,
    'reference': reference,
    'status': status.name,
    'summary': summary,
    'nextStep': nextStep,
    'deadlineAt': deadlineAt,
    'linkedTodoId': linkedTodoId,
    'tags': tags,
    'createdAt': createdAt,
  };

  CaseRecord copyWith({
    String? title,
    List<String>? contacts,
    String? reference,
    CaseStatus? status,
    String? summary,
    String? nextStep,
    int? Function()? deadlineAt,
    String? Function()? linkedTodoId,
    List<String>? tags,
    int? createdAt,
    int? updatedAt,
    bool? deleted,
  }) => CaseRecord(
    shortId: shortId,
    title: title ?? this.title,
    contacts: contacts ?? this.contacts,
    reference: reference ?? this.reference,
    status: status ?? this.status,
    summary: summary ?? this.summary,
    nextStep: nextStep ?? this.nextStep,
    deadlineAt: deadlineAt != null ? deadlineAt() : this.deadlineAt,
    linkedTodoId: linkedTodoId != null ? linkedTodoId() : this.linkedTodoId,
    tags: tags ?? this.tags,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
  );
}
