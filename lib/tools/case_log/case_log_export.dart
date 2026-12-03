import 'dart:typed_data';

import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/helpers/markdown_to_pdf_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/tools/case_log/models/case_attachment.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';

class CaseLogExport {
  CaseLogExport._();

  static String statusLabel(CaseStatus s, AppLocalizations l10n) => switch (s) {
    CaseStatus.actionNeeded => l10n.caseLogStatusActionNeeded,
    CaseStatus.waiting => l10n.caseLogStatusWaiting,
    CaseStatus.deadline => l10n.caseLogStatusDeadline,
    CaseStatus.closed => l10n.caseLogStatusClosed,
  };

  static String directionLabel(CaseEntryDirection d, AppLocalizations l10n) =>
      switch (d) {
        CaseEntryDirection.outgoing => l10n.caseLogDirOutgoing,
        CaseEntryDirection.incoming => l10n.caseLogDirIncoming,
        CaseEntryDirection.call => l10n.caseLogDirCall,
        CaseEntryDirection.note => l10n.caseLogDirNote,
      };

  static String channelLabel(CaseEntryChannel c, AppLocalizations l10n) =>
      switch (c) {
        CaseEntryChannel.email => l10n.caseLogChannelEmail,
        CaseEntryChannel.letter => l10n.caseLogChannelLetter,
        CaseEntryChannel.phone => l10n.caseLogChannelPhone,
        CaseEntryChannel.chat => l10n.caseLogChannelChat,
        CaseEntryChannel.inPerson => l10n.caseLogChannelInPerson,
        CaseEntryChannel.other => l10n.caseLogChannelOther,
      };

  static String sanitizeFileName(String title) {
    final cleaned = title
        .trim()
        .replaceAll(RegExp(r'[^\w\s-]+', unicode: true), '')
        .replaceAll(RegExp(r'\s+'), '_');
    return cleaned.isEmpty ? 'case_protocol' : cleaned;
  }

  /// Chronological Markdown protocol (oldest first) with YAML frontmatter.
  /// Matches [CaseLogImport.parseMarkdown] for lossless round-trips and renders
  /// cleanly in the built-in Markdown viewer.
  static String buildMarkdown({
    required CaseRecord record,
    required List<CaseEntry> entries,
    required List<CaseAttachment> attachments,
    required AppLocalizations l10n,
  }) {
    final isoDate = DateFormat('yyyy-MM-dd');
    final isoDateTime = DateFormat('yyyy-MM-dd HH:mm');
    final chronological = [...entries]
      ..sort((a, b) => a.occurredAt.compareTo(b.occurredAt));

    final buf = StringBuffer()
      ..writeln('---')
      ..writeln('title: ${_yamlScalar(record.title)}')
      ..writeln('status: ${record.status.name}');
    if (record.contacts.isNotEmpty) {
      buf.writeln('contacts:');
      for (final c in record.contacts) {
        buf.writeln('  - ${_yamlScalar(c)}');
      }
    }
    if (record.reference.isNotEmpty) {
      buf.writeln('reference: ${_yamlScalar(record.reference)}');
    }
    if (record.deadline != null) {
      buf.writeln('deadline: ${isoDate.format(record.deadline!)}');
    }
    if (record.nextStep.isNotEmpty) {
      buf.writeln('next_step: ${_yamlScalar(record.nextStep)}');
    }
    if (record.tags.isNotEmpty) {
      buf.writeln('tags:');
      for (final t in record.tags) {
        buf.writeln('  - ${_yamlScalar(t)}');
      }
    }
    buf
      ..writeln('exported_at: ${isoDateTime.format(DateTime.now())}')
      ..writeln('---')
      ..writeln()
      ..writeln('# ${record.title}')
      ..writeln();

    if (record.summary.isNotEmpty) {
      buf
        ..writeln('## ${l10n.caseLogFieldSummary}')
        ..writeln()
        ..writeln(record.summary)
        ..writeln();
    }

    buf
      ..writeln('## ${l10n.caseLogTimelineTitle}')
      ..writeln();
    if (chronological.isEmpty) {
      buf.writeln('_${l10n.caseLogTimelineEmpty}_');
    } else {
      for (final entry in chronological) {
        buf.writeln(
          '### ${isoDateTime.format(entry.occurred)} | ${entry.direction.name} | ${entry.channel.name} | ${entry.title}',
        );
        if (entry.participants.isNotEmpty) {
          buf.writeln('Participants: ${entry.participants.join(', ')}');
        }
        if (entry.body.isNotEmpty) {
          buf
            ..writeln()
            ..writeln(entry.body);
        }
        final entryAtts = attachments.where((a) => a.entryId == entry.shortId);
        if (entryAtts.isNotEmpty) {
          buf.writeln();
          buf.writeln('**${l10n.caseLogAttachments}:**');
          for (final a in entryAtts) {
            buf.writeln('- ${a.name}');
          }
        }
        buf.writeln();
      }
    }

    final caseAtts = attachments.where((a) => a.entryId == null);
    if (caseAtts.isNotEmpty) {
      buf
        ..writeln('## ${l10n.caseLogAttachments}')
        ..writeln();
      for (final a in caseAtts) {
        buf.writeln('- ${a.name}');
      }
      buf.writeln();
    }

    return buf.toString();
  }

  /// Self-contained AI handoff document (prompt + full chronological case
  /// protocol) ready to paste into a chat or attach as a `.md` file so an AI
  /// can continue discussing the case and output clean append-import blocks.
  static String buildAiContext({
    required CaseRecord record,
    required List<CaseEntry> entries,
    required List<CaseAttachment> attachments,
    required AppLocalizations l10n,
  }) {
    final protocol = buildMarkdown(
      record: record,
      entries: entries,
      attachments: attachments,
      l10n: l10n,
    ).trim();

    if (l10n.localeName.startsWith('de')) {
      return '''Du hilfst mir dabei, den folgenden laufenden Vorgang weiterzuverfolgen, Antworten zu formulieren, Fristen einzuschätzen und neue Ereignisse sauber zu dokumentieren.

Wenn ich dich um ein **Update für meine Vorgangs-App** bitte, gib einen einzelnen Markdown-Block mit **NUR geänderten Feldern** und **NUR NEUEN Einträgen** (keine alten Einträge wiederholen) in genau diesem Format aus:

```markdown
---
status: <actionNeeded | waiting | deadline | closed — nur falls geändert>
deadline: <YYYY-MM-DD — nur falls neu/geändert>
next_step: <Konkreter nächster Schritt — nur falls geändert>
---

## Stand

<Optional: aktualisierte Zusammenfassung — weglassen falls unverändert>

## Verlauf

### YYYY-MM-DD HH:MM | <outgoing|incoming|call|note> | <email|letter|phone|chat|inPerson|other> | <Kurzer Betreff>
Participants: <Empfänger/Absender/CC kommagetrennt>

<Wichtige Fakten, Zusagen, Fristen oder Zitate in Markdown>
```

---

# Aktueller Vorgangs-Auszug

$protocol

---

Was neu passiert ist / Meine Frage:
''';
    }

    return '''Help me continue tracking this ongoing case: draft replies, assess deadlines, and document new developments cleanly.

Whenever I ask you for an **update for my Case Log app**, output a single Markdown block with **ONLY changed fields** and **ONLY NEW entries** (do not repeat existing entries) in this exact format:

```markdown
---
status: <actionNeeded | waiting | deadline | closed — only if changed>
deadline: <YYYY-MM-DD — only if new/changed>
next_step: <Concrete next action — only if changed>
---

## Summary

<Optional: updated current status — omit if unchanged>

## Timeline

### YYYY-MM-DD HH:MM | <outgoing|incoming|call|note> | <email|letter|phone|chat|inPerson|other> | <Short subject>
Participants: <Comma-separated recipients/senders/CC>

<Key facts, commitments, deadlines or quotes in Markdown>
```

---

# Current Case Record

$protocol

---

What happened next / My question:
''';
  }

  static String _yamlScalar(String value) {
    final clean = value.replaceAll('\r\n', ' ').replaceAll('\n', ' ').trim();
    if (clean.isEmpty) return '""';
    final needsQuotes = RegExp(
      r'[:#\[\]{},&*!|>\x27"%@`]|^[-? ]| $',
    ).hasMatch(clean);
    if (!needsQuotes) return clean;
    return '"${clean.replaceAll('\\', '\\\\').replaceAll('"', '\\"')}"';
  }

  /// Chronological PDF protocol (oldest first) suitable as evidence record.
  static Future<Uint8List> buildPdf({
    required CaseRecord record,
    required List<CaseEntry> entries,
    required List<CaseAttachment> attachments,
    required Future<Uint8List?> Function(String attachmentId) loadBytes,
    required AppLocalizations l10n,
  }) async {
    final theme = await MarkdownToPdfConverter.loadTheme();
    final doc = pw.Document(theme: theme);
    final dateFmt = DateFormat.yMMMd(l10n.localeName);
    final dtFmt = DateFormat.yMMMd(l10n.localeName).add_Hm();
    final chronological = [...entries]
      ..sort((a, b) => a.occurredAt.compareTo(b.occurredAt));

    final summaryBlocks = await MarkdownToPdfConverter.renderBlocks(
      record.summary,
    );
    final bodyBlocksByEntry = <String, List<pw.Widget>>{};
    for (final entry in chronological) {
      if (entry.body.trim().isNotEmpty) {
        bodyBlocksByEntry[entry.shortId] =
            await MarkdownToPdfConverter.renderBlocks(entry.body);
      }
    }

    final imageCache = <String, pw.MemoryImage>{};
    for (final att in attachments) {
      if (att.isImage) {
        final bytes = await loadBytes(att.shortId);
        if (bytes != null) {
          try {
            imageCache[att.shortId] = pw.MemoryImage(bytes);
          } catch (_) {}
        }
      }
    }

    // Number exhibits chronologically (entry attachments in entry order, then case-level).
    final entryById = {for (final e in chronological) e.shortId: e};
    final orderedExhibits =
        <({String code, CaseAttachment att, CaseEntry? entry})>[];
    final exhibitCodeById = <String, String>{};
    var exhibitNum = 1;
    for (final entry in chronological) {
      for (final att in attachments) {
        if (att.entryId == entry.shortId) {
          final code = 'A${exhibitNum++}';
          exhibitCodeById[att.shortId] = code;
          orderedExhibits.add((code: code, att: att, entry: entry));
        }
      }
    }
    for (final att in attachments) {
      if (att.entryId == null || !entryById.containsKey(att.entryId)) {
        final code = 'A${exhibitNum++}';
        exhibitCodeById[att.shortId] = code;
        orderedExhibits.add((code: code, att: att, entry: null));
      }
    }

    final runningHeader = record.reference.isNotEmpty
        ? '${record.title} · ${record.reference}'
        : record.title;

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(36),
        header: (context) => context.pageNumber == 1
            ? pw.SizedBox.shrink()
            : pw.Container(
                margin: const pw.EdgeInsets.only(bottom: 10),
                padding: const pw.EdgeInsets.only(bottom: 4),
                decoration: const pw.BoxDecoration(
                  border: pw.Border(
                    bottom: pw.BorderSide(color: PdfColors.grey300, width: 0.5),
                  ),
                ),
                child: pw.Text(
                  runningHeader,
                  maxLines: 1,
                  style: const pw.TextStyle(
                    fontSize: 8,
                    color: PdfColors.grey600,
                  ),
                ),
              ),
        footer: (context) => pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Text(
              l10n.caseLogPdfGenerated(dtFmt.format(DateTime.now())),
              style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
            ),
            pw.Text(
              '${context.pageNumber} / ${context.pagesCount}',
              style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey600),
            ),
          ],
        ),
        build: (context) => [
          pw.Text(
            record.title,
            style: const pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 8),
          pw.Container(
            padding: const pw.EdgeInsets.all(10),
            decoration: const pw.BoxDecoration(
              color: PdfColors.grey100,
              borderRadius: pw.BorderRadius.all(pw.Radius.circular(6)),
            ),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                _metaLine(
                  l10n.caseLogFieldStatus,
                  statusLabel(record.status, l10n),
                ),
                if (record.contacts.isNotEmpty)
                  _metaLine(l10n.caseLogContacts, record.contacts.join(', ')),
                if (record.reference.isNotEmpty)
                  _metaLine(l10n.caseLogFieldReference, record.reference),
                if (record.deadline != null)
                  _metaLine(
                    l10n.caseLogFieldDeadline,
                    dateFmt.format(record.deadline!),
                  ),
                if (record.tags.isNotEmpty)
                  _metaLine(
                    l10n.caseLogFieldTags,
                    record.tags.map((t) => '#$t').join(' '),
                  ),
              ],
            ),
          ),
          if (summaryBlocks.isNotEmpty) ...[
            pw.SizedBox(height: 14),
            pw.Text(
              l10n.caseLogFieldSummary,
              style: const pw.TextStyle(
                fontSize: 13,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 4),
            ...summaryBlocks,
          ],
          if (record.nextStep.isNotEmpty) ...[
            pw.SizedBox(height: 10),
            pw.Text(
              l10n.caseLogFieldNextStep,
              style: const pw.TextStyle(
                fontSize: 12,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 4),
            pw.Text(record.nextStep, style: const pw.TextStyle(fontSize: 10)),
          ],
          pw.SizedBox(height: 16),
          pw.Divider(color: PdfColors.grey400),
          pw.SizedBox(height: 8),
          pw.Text(
            l10n.caseLogTimelineTitle,
            style: const pw.TextStyle(
              fontSize: 14,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 8),
          if (chronological.isEmpty)
            pw.Text(
              l10n.caseLogTimelineEmpty,
              style: const pw.TextStyle(
                fontSize: 10,
                fontStyle: pw.FontStyle.italic,
                color: PdfColors.grey700,
              ),
            )
          else
            // Emitted as flat breakable blocks so long bodies and multiple images
            // paginate cleanly instead of overflowing a single non-spanning box.
            for (final entry in chronological) ...[
              pw.Container(
                margin: const pw.EdgeInsets.only(top: 6, bottom: 6),
                padding: const pw.EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 7,
                ),
                decoration: const pw.BoxDecoration(
                  color: PdfColors.grey100,
                  border: pw.Border(
                    left: pw.BorderSide(color: PdfColors.blueGrey600, width: 3),
                  ),
                ),
                child: pw.Column(
                  crossAxisAlignment: pw.CrossAxisAlignment.start,
                  children: [
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text(
                          '${directionLabel(entry.direction, l10n)} · ${channelLabel(entry.channel, l10n)}',
                          style: const pw.TextStyle(
                            fontSize: 9,
                            fontWeight: pw.FontWeight.bold,
                            color: PdfColors.blueGrey800,
                          ),
                        ),
                        pw.Text(
                          dtFmt.format(entry.occurred),
                          style: const pw.TextStyle(
                            fontSize: 9,
                            color: PdfColors.grey700,
                          ),
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 3),
                    pw.Text(
                      entry.title,
                      style: const pw.TextStyle(
                        fontSize: 11,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                    if (entry.participants.isNotEmpty) ...[
                      pw.SizedBox(height: 2),
                      pw.Text(
                        '${l10n.caseLogEntryParticipants}: ${entry.participants.join(', ')}',
                        style: const pw.TextStyle(
                          fontSize: 8.5,
                          color: PdfColors.grey700,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              ...?bodyBlocksByEntry[entry.shortId],
              ..._attachmentWidgets(
                attachments.where((a) => a.entryId == entry.shortId).toList(),
                exhibitCodeById,
                imageCache,
                l10n,
              ),
              pw.SizedBox(height: 8),
              pw.Divider(color: PdfColors.grey300, height: 1),
            ],
          if (attachments.any((a) => a.entryId == null)) ...[
            pw.SizedBox(height: 12),
            pw.Text(
              l10n.caseLogAttachments,
              style: const pw.TextStyle(
                fontSize: 13,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 4),
            ..._attachmentWidgets(
              attachments.where((a) => a.entryId == null).toList(),
              exhibitCodeById,
              imageCache,
              l10n,
            ),
          ],
          if (orderedExhibits.isNotEmpty) ...[
            pw.SizedBox(height: 16),
            pw.Divider(color: PdfColors.grey400),
            pw.SizedBox(height: 8),
            pw.Text(
              l10n.caseLogPdfAttachmentIndex,
              style: const pw.TextStyle(
                fontSize: 13,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
            pw.SizedBox(height: 6),
            pw.Table(
              border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.5),
              columnWidths: const {
                0: pw.FixedColumnWidth(36),
                1: pw.FlexColumnWidth(2.4),
                2: pw.FixedColumnWidth(54),
                3: pw.FlexColumnWidth(2.2),
              },
              children: [
                for (final item in orderedExhibits)
                  pw.TableRow(
                    children: [
                      _indexCell(item.code, bold: true),
                      _indexCell(item.att.name),
                      _indexCell(FormatHelper.fileSize(item.att.size)),
                      _indexCell(
                        item.entry != null
                            ? '${dateFmt.format(item.entry!.occurred)} · ${item.entry!.title}'
                            : l10n.caseLogPdfAttachmentCaseLevel,
                      ),
                    ],
                  ),
              ],
            ),
          ],
        ],
      ),
    );

    return doc.save();
  }

  static pw.Widget _indexCell(String text, {bool bold = false}) => pw.Padding(
    padding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 4),
    child: pw.Text(
      text,
      style: pw.TextStyle(
        fontSize: 8.5,
        fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
      ),
    ),
  );

  static pw.Widget _metaLine(String label, String value) => pw.Padding(
    padding: const pw.EdgeInsets.only(bottom: 2),
    child: pw.Row(
      crossAxisAlignment: pw.CrossAxisAlignment.start,
      children: [
        pw.SizedBox(
          width: 130,
          child: pw.Text(
            '$label:',
            style: const pw.TextStyle(
              fontSize: 9,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
        ),
        pw.Expanded(
          child: pw.Text(value, style: const pw.TextStyle(fontSize: 9)),
        ),
      ],
    ),
  );

  static List<pw.Widget> _attachmentWidgets(
    List<CaseAttachment> atts,
    Map<String, String> exhibitCodeById,
    Map<String, pw.MemoryImage> imageCache,
    AppLocalizations l10n,
  ) {
    if (atts.isEmpty) return const [];
    String labelFor(CaseAttachment a) {
      final code = exhibitCodeById[a.shortId];
      return code == null ? a.name : '[$code] ${a.name}';
    }

    return [
      pw.SizedBox(height: 6),
      pw.Text(
        '${l10n.caseLogAttachments}: ${atts.map(labelFor).join(', ')}',
        style: const pw.TextStyle(fontSize: 8.5, color: PdfColors.grey700),
      ),
      for (final att in atts)
        if (imageCache[att.shortId] case final img?)
          pw.Padding(
            padding: const pw.EdgeInsets.only(top: 6),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.ConstrainedBox(
                  constraints: const pw.BoxConstraints(
                    maxHeight: 220,
                    maxWidth: 420,
                  ),
                  child: pw.Image(img, fit: pw.BoxFit.contain),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  labelFor(att),
                  style: const pw.TextStyle(
                    fontSize: 7.5,
                    color: PdfColors.grey600,
                  ),
                ),
              ],
            ),
          ),
    ];
  }
}
