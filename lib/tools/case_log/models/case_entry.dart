import 'dart:convert';

enum CaseEntryDirection {
  outgoing,
  incoming,
  call,
  note;

  static CaseEntryDirection fromName(String? raw) => values.firstWhere(
    (d) => d.name == raw,
    orElse: () => CaseEntryDirection.note,
  );
}

enum CaseEntryChannel {
  email,
  letter,
  phone,
  chat,
  inPerson,
  other;

  static CaseEntryChannel fromName(String? raw) => values.firstWhere(
    (c) => c.name == raw,
    orElse: () => CaseEntryChannel.other,
  );
}

class CaseEntry {
  final String shortId;
  final String caseId;
  final int occurredAt;
  final CaseEntryDirection direction;
  final CaseEntryChannel channel;
  final String title;
  final String body;
  final List<String> participants;
  final int createdAt;
  final int updatedAt;
  final bool deleted;

  const CaseEntry({
    required this.shortId,
    required this.caseId,
    required this.occurredAt,
    required this.direction,
    required this.channel,
    required this.title,
    this.body = '',
    this.participants = const [],
    required this.createdAt,
    required this.updatedAt,
    this.deleted = false,
  });

  DateTime get occurred => DateTime.fromMillisecondsSinceEpoch(occurredAt);

  factory CaseEntry.fromMap(Map<String, Object?> map) => CaseEntry(
    shortId: map['short_id'] as String? ?? '',
    caseId: map['case_id'] as String? ?? '',
    occurredAt: map['occurred_at'] as int? ?? 0,
    direction: CaseEntryDirection.fromName(map['direction'] as String?),
    channel: CaseEntryChannel.fromName(map['channel'] as String?),
    title: map['title'] as String? ?? '',
    body: map['body'] as String? ?? '',
    participants: _decodeList(map['participants'] as String?),
    createdAt: map['created_at'] as int? ?? 0,
    updatedAt: map['updated_at'] as int? ?? 0,
    deleted: (map['deleted'] as int? ?? 0) == 1,
  );

  factory CaseEntry.fromJson(
    String shortId,
    Map<String, dynamic> json, {
    required int updatedAt,
    bool deleted = false,
  }) => CaseEntry(
    shortId: shortId,
    caseId: json['caseId'] as String? ?? '',
    occurredAt: json['occurredAt'] as int? ?? updatedAt,
    direction: CaseEntryDirection.fromName(json['direction'] as String?),
    channel: CaseEntryChannel.fromName(json['channel'] as String?),
    title: json['title'] as String? ?? '',
    body: json['body'] as String? ?? '',
    participants: [
      for (final p in json['participants'] as List? ?? const [])
        if (p is String && p.trim().isNotEmpty) p.trim(),
    ],
    createdAt: json['createdAt'] as int? ?? updatedAt,
    updatedAt: updatedAt,
    deleted: deleted,
  );

  static List<String> _decodeList(String? raw) {
    if (raw == null || raw.isEmpty) return const [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! List) return const [];
      return [
        for (final p in decoded)
          if (p is String && p.trim().isNotEmpty) p.trim(),
      ];
    } catch (_) {
      return const [];
    }
  }

  Map<String, Object?> toRow() => {
    'short_id': shortId,
    'case_id': caseId,
    'occurred_at': occurredAt,
    'direction': direction.name,
    'channel': channel.name,
    'title': title,
    'body': body,
    'participants': jsonEncode(participants),
    'created_at': createdAt,
    'updated_at': updatedAt,
    'deleted': deleted ? 1 : 0,
  };

  Map<String, dynamic> toJson() => {
    'caseId': caseId,
    'occurredAt': occurredAt,
    'direction': direction.name,
    'channel': channel.name,
    'title': title,
    'body': body,
    'participants': participants,
    'createdAt': createdAt,
  };

  CaseEntry copyWith({
    int? occurredAt,
    CaseEntryDirection? direction,
    CaseEntryChannel? channel,
    String? title,
    String? body,
    List<String>? participants,
    int? updatedAt,
    bool? deleted,
  }) => CaseEntry(
    shortId: shortId,
    caseId: caseId,
    occurredAt: occurredAt ?? this.occurredAt,
    direction: direction ?? this.direction,
    channel: channel ?? this.channel,
    title: title ?? this.title,
    body: body ?? this.body,
    participants: participants ?? this.participants,
    createdAt: createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deleted: deleted ?? this.deleted,
  );
}
