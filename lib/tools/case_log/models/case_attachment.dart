import 'dart:typed_data';

class CaseAttachment {
  final String shortId;
  final String caseId;
  final String? entryId;
  final String name;
  final String mimeType;
  final int size;
  final Uint8List? thumbnail;
  final int createdAt;
  final int updatedAt;

  const CaseAttachment({
    required this.shortId,
    required this.caseId,
    this.entryId,
    required this.name,
    required this.mimeType,
    required this.size,
    this.thumbnail,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isImage => mimeType.startsWith('image/');

  factory CaseAttachment.fromMap(Map<String, Object?> map) => CaseAttachment(
    shortId: map['short_id'] as String? ?? '',
    caseId: map['case_id'] as String? ?? '',
    entryId: map['entry_id'] as String?,
    name: map['name'] as String? ?? '',
    mimeType: map['mime_type'] as String? ?? 'application/octet-stream',
    size: map['size'] as int? ?? 0,
    thumbnail: map['thumbnail'] as Uint8List?,
    createdAt: map['created_at'] as int? ?? 0,
    updatedAt: map['updated_at'] as int? ?? 0,
  );
}
