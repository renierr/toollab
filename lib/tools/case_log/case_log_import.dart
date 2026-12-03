import 'package:tool_lab/helpers/frontmatter_helper.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';

class ImportedCaseEntry {
  final int occurredAt;
  final CaseEntryDirection direction;
  final CaseEntryChannel channel;
  final String title;
  final String body;
  final List<String> participants;

  const ImportedCaseEntry({
    required this.occurredAt,
    required this.direction,
    required this.channel,
    required this.title,
    this.body = '',
    this.participants = const [],
  });
}

class CaseImportResult {
  final String title;
  final List<String> contacts;
  final String reference;
  final CaseStatus status;
  final String summary;
  final String nextStep;
  final int? deadlineAt;
  final List<String> tags;
  final List<ImportedCaseEntry> entries;
  final String? warning;
  final bool hasStatus;
  final bool hasDeadline;
  final bool hasReference;
  final bool hasNextStep;
  final bool hasSummary;

  const CaseImportResult({
    required this.title,
    this.contacts = const [],
    this.reference = '',
    this.status = CaseStatus.actionNeeded,
    this.summary = '',
    this.nextStep = '',
    this.deadlineAt,
    this.tags = const [],
    this.entries = const [],
    this.warning,
    this.hasStatus = false,
    this.hasDeadline = false,
    this.hasReference = false,
    this.hasNextStep = false,
    this.hasSummary = false,
  });

  bool get isValid => title.trim().isNotEmpty;

  bool get hasMetadataUpdates =>
      hasStatus ||
      hasDeadline ||
      hasReference ||
      hasNextStep ||
      contacts.isNotEmpty ||
      tags.isNotEmpty;

  bool get hasAppendableContent =>
      entries.isNotEmpty || hasSummary || hasMetadataUpdates;
}

class CaseLogImport {
  CaseLogImport._();

  static final _isoDate = RegExp(
    r'^(\d{4})-(\d{1,2})-(\d{1,2})(?:[ T](\d{1,2}):(\d{2}))?$',
  );
  static final _deDate = RegExp(
    r'^(\d{1,2})\.(\d{1,2})\.(\d{4})(?:[ ,T]+(\d{1,2}):(\d{2}))?$',
  );
  static final _participantsLine = RegExp(
    r'^_?(?:participants|recipients|beteiligte|empf[aä]nger|an|von|cc)\s*:\s*(.+?)_?$',
    caseSensitive: false,
  );

  /// Parses a Markdown document (optionally starting with YAML frontmatter)
  /// into a case record and its chronological entries.
  static CaseImportResult parseMarkdown(String raw) {
    final fm = FrontmatterHelper.parse(raw);
    final fields = fm.fields;
    final body = fm.body.replaceAll('\r\n', '\n');

    var title = _firstString(fields, ['title', 'titel', 'subject', 'betreff']);
    final contacts = _stringList(fields, [
      'contacts',
      'kontakte',
      'beteiligte',
      'counterparty',
      'gegenpartei',
      'kontakt',
    ]);
    final reference = _firstString(fields, [
      'reference',
      'aktenzeichen',
      'ref',
      'ticket',
    ]);
    final rawStatus = _firstString(fields, ['status']);
    final status = _parseStatus(rawStatus);
    var nextStep = _firstString(fields, [
      'next_step',
      'nextStep',
      'naechster_schritt',
      'nächster_schritt',
    ]);
    final deadlineAt = _parseDate(
      _firstString(fields, ['deadline', 'frist', 'due']),
      dateOnly: true,
    );
    final tags = _stringList(fields, ['tags', 'schlagworte']);
    var summary = _firstString(fields, ['summary', 'stand', 'zusammenfassung']);

    final lines = body.split('\n');
    final summaryBuf = <String>[];
    final nextStepBuf = <String>[];
    final entries = <ImportedCaseEntry>[];

    // Section state: none, summary, nextStep, timeline, other
    var section = 'none';
    var inFence = false;
    String? curHeader;
    final curBody = <String>[];

    void flushEntry() {
      if (curHeader == null) return;
      entries.add(_buildEntry(curHeader!, curBody));
      curHeader = null;
      curBody.clear();
    }

    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.startsWith('```') || trimmed.startsWith('~~~')) {
        inFence = !inFence;
      } else if (!inFence) {
        if (trimmed.startsWith('# ') && !trimmed.startsWith('## ')) {
          if (title.isEmpty) {
            title = trimmed.substring(2).trim();
          }
          continue;
        }
        if (trimmed.startsWith('## ') && !trimmed.startsWith('### ')) {
          flushEntry();
          final heading = trimmed.substring(3).trim().toLowerCase();
          if (_isSummaryHeading(heading)) {
            section = 'summary';
          } else if (_isNextStepHeading(heading)) {
            section = 'nextStep';
          } else if (_isTimelineHeading(heading)) {
            section = 'timeline';
          } else {
            section = 'other';
          }
          continue;
        }
        if (trimmed.startsWith('### ') &&
            (section == 'timeline' || section == 'none')) {
          flushEntry();
          section = 'timeline';
          curHeader = trimmed.substring(4).trim();
          continue;
        }
      }

      switch (section) {
        case 'summary':
          summaryBuf.add(line);
        case 'nextStep':
          nextStepBuf.add(line);
        case 'timeline':
          if (curHeader != null) curBody.add(line);
        default:
          break;
      }
    }
    flushEntry();

    final parsedSummary = summaryBuf.join('\n').trim();
    if (parsedSummary.isNotEmpty) {
      summary = parsedSummary;
    }
    final parsedNextStep = nextStepBuf.join('\n').trim();
    if (parsedNextStep.isNotEmpty) {
      nextStep = parsedNextStep;
    }

    return CaseImportResult(
      title: title,
      contacts: contacts,
      reference: reference,
      status: status,
      summary: summary,
      nextStep: nextStep,
      deadlineAt: deadlineAt,
      tags: tags,
      entries: entries,
      warning: fm.error,
      hasStatus: rawStatus.isNotEmpty,
      hasDeadline: deadlineAt != null,
      hasReference: reference.isNotEmpty,
      hasNextStep: nextStep.isNotEmpty,
      hasSummary: summary.isNotEmpty,
    );
  }

  /// Splits [incoming] into genuinely new entries vs duplicates already
  /// present in [existing], matching on minute-precision timestamp, direction
  /// and normalized title so Markdown round-trips deduplicate cleanly.
  static ({List<ImportedCaseEntry> added, int skipped}) deduplicateEntries(
    List<ImportedCaseEntry> incoming,
    List<CaseEntry> existing,
  ) {
    String keyFor(int occurredAt, CaseEntryDirection dir, String title) =>
        '${occurredAt ~/ 60000}|${dir.name}|${title.trim().toLowerCase()}';

    final seen = {
      for (final e in existing) keyFor(e.occurredAt, e.direction, e.title),
    };
    final added = <ImportedCaseEntry>[];
    var skipped = 0;
    for (final e in incoming) {
      final k = keyFor(e.occurredAt, e.direction, e.title);
      if (seen.add(k)) {
        added.add(e);
      } else {
        skipped++;
      }
    }
    return (added: added, skipped: skipped);
  }

  static ImportedCaseEntry _buildEntry(String header, List<String> bodyLines) {
    final now = DateTime.now().millisecondsSinceEpoch;
    int? occurredAt;
    var direction = CaseEntryDirection.note;
    var channel = CaseEntryChannel.other;
    String entryTitle;

    // Preferred pipe syntax: "YYYY-MM-DD HH:MM | outgoing | email | Subject"
    final parts = header.split('|').map((s) => s.trim()).toList();
    if (parts.length >= 4) {
      occurredAt = _parseDate(parts[0]);
      direction = _parseDirection(parts[1]);
      channel = _parseChannel(parts[2]);
      entryTitle = parts.sublist(3).join(' | ').trim();
    } else if (parts.length == 3) {
      occurredAt = _parseDate(parts[0]);
      direction = _parseDirection(parts[1]);
      entryTitle = parts[2];
    } else if (parts.length == 2) {
      occurredAt = _parseDate(parts[0]);
      entryTitle = parts[1];
    } else {
      // Fallback: "YYYY-MM-DD HH:MM - Subject" or plain title
      final dashMatch = RegExp(
        r'^(\d{4}-\d{1,2}-\d{1,2}(?:[ T]\d{1,2}:\d{2})?|\d{1,2}\.\d{1,2}\.\d{4}(?:[ ,]+\d{1,2}:\d{2})?)\s*[—–-]\s*(.+)$',
      ).firstMatch(header);
      if (dashMatch != null) {
        occurredAt = _parseDate(dashMatch.group(1)!);
        entryTitle = dashMatch.group(2)!.trim();
      } else {
        entryTitle = header.trim();
      }
    }

    final participants = <String>[];
    final keptLines = <String>[];
    var checkingMeta = true;
    for (final line in bodyLines) {
      final t = line.trim();
      if (checkingMeta && t.isEmpty) continue;
      if (checkingMeta) {
        final m = _participantsLine.firstMatch(t);
        if (m != null) {
          for (final p in m.group(1)!.split(RegExp(r'[,;]'))) {
            final clean = p.trim();
            if (clean.isNotEmpty && !participants.contains(clean)) {
              participants.add(clean);
            }
          }
          continue;
        }
        checkingMeta = false;
      }
      keptLines.add(line);
    }

    return ImportedCaseEntry(
      occurredAt: occurredAt ?? now,
      direction: direction,
      channel: channel,
      title: entryTitle.isEmpty ? header : entryTitle,
      body: keptLines.join('\n').trim(),
      participants: participants,
    );
  }

  static bool _isSummaryHeading(String h) =>
      h.contains('summary') ||
      h.contains('stand') ||
      h.contains('zusammenfassung') ||
      h.contains('status');

  static bool _isNextStepHeading(String h) =>
      h.contains('next step') ||
      h.contains('nächster schritt') ||
      h.contains('naechster schritt');

  static bool _isTimelineHeading(String h) =>
      h.contains('timeline') ||
      h.contains('verlauf') ||
      h.contains('chronolog') ||
      h.contains('protokoll') ||
      h.contains('log');

  static String _firstString(Map<String, dynamic> map, List<String> keys) {
    for (final k in keys) {
      final v = _lookupIgnoreCase(map, k);
      if (v == null) continue;
      final s = FrontmatterHelper.formatValue(v).trim();
      if (s.isNotEmpty) return s;
    }
    return '';
  }

  static List<String> _stringList(Map<String, dynamic> map, List<String> keys) {
    final out = <String>[];
    for (final k in keys) {
      final v = _lookupIgnoreCase(map, k);
      if (v == null) continue;
      if (v is List) {
        for (final item in v) {
          final s = FrontmatterHelper.formatValue(item).trim();
          if (s.isNotEmpty && !out.contains(s)) out.add(s);
        }
      } else {
        for (final part in FrontmatterHelper.formatValue(
          v,
        ).split(RegExp(r'[,;]'))) {
          final s = part.trim();
          if (s.isNotEmpty && !out.contains(s)) out.add(s);
        }
      }
      if (out.isNotEmpty) return out;
    }
    return out;
  }

  static dynamic _lookupIgnoreCase(Map<String, dynamic> map, String key) {
    if (map.containsKey(key)) return map[key];
    final lower = key.toLowerCase();
    for (final e in map.entries) {
      if (e.key.toLowerCase() == lower) return e.value;
    }
    return null;
  }

  static CaseStatus _parseStatus(String raw) {
    final v = raw.trim().toLowerCase();
    return switch (v) {
      'waiting' || 'warte' || 'wartend' => CaseStatus.waiting,
      'deadline' || 'frist' || 'frist läuft' => CaseStatus.deadline,
      'closed' || 'abgeschlossen' || 'erledigt' || 'done' => CaseStatus.closed,
      _ => CaseStatus.actionNeeded,
    };
  }

  static CaseEntryDirection _parseDirection(String raw) {
    final v = raw.trim().toLowerCase();
    if (v.contains('call') ||
        v.contains('telefon') ||
        v.contains('anruf') ||
        v.contains('termin') ||
        v.contains('meeting') ||
        v.contains('gespräch') ||
        v.contains('gespraech')) {
      return CaseEntryDirection.call;
    }
    if (v == 'note' ||
        v.contains('notiz') ||
        v.contains('intern') ||
        v.contains('hinweis')) {
      return CaseEntryDirection.note;
    }
    if (v.startsWith('out') ||
        v.contains('sent') ||
        v.contains('gesendet') ||
        v.contains('ausgehend')) {
      return CaseEntryDirection.outgoing;
    }
    if (v == 'in' ||
        v.startsWith('incom') ||
        v.contains('recv') ||
        v.contains('receiv') ||
        v.contains('empfangen') ||
        v.contains('eingehend')) {
      return CaseEntryDirection.incoming;
    }
    return CaseEntryDirection.note;
  }

  static CaseEntryChannel _parseChannel(String raw) {
    final v = raw.trim().toLowerCase();
    if (v.contains('mail')) return CaseEntryChannel.email;
    if (v.contains('letter') || v.contains('brief') || v.contains('post')) {
      return CaseEntryChannel.letter;
    }
    if (v.contains('phone') || v.contains('telefon') || v.contains('anruf')) {
      return CaseEntryChannel.phone;
    }
    if (v.contains('chat') ||
        v.contains('whatsapp') ||
        v.contains('sms') ||
        v.contains('messenger')) {
      return CaseEntryChannel.chat;
    }
    if (v.contains('person') ||
        v.contains('persönlich') ||
        v.contains('vor ort')) {
      return CaseEntryChannel.inPerson;
    }
    return CaseEntryChannel.other;
  }

  static int? _parseDate(String raw, {bool dateOnly = false}) {
    final s = raw.trim();
    if (s.isEmpty) return null;
    final iso = _isoDate.firstMatch(s);
    if (iso != null) {
      final dt = DateTime(
        int.parse(iso.group(1)!),
        int.parse(iso.group(2)!),
        int.parse(iso.group(3)!),
        dateOnly ? 0 : int.tryParse(iso.group(4) ?? '') ?? 12,
        dateOnly ? 0 : int.tryParse(iso.group(5) ?? '') ?? 0,
      );
      return dt.millisecondsSinceEpoch;
    }
    final de = _deDate.firstMatch(s);
    if (de != null) {
      final dt = DateTime(
        int.parse(de.group(3)!),
        int.parse(de.group(2)!),
        int.parse(de.group(1)!),
        dateOnly ? 0 : int.tryParse(de.group(4) ?? '') ?? 12,
        dateOnly ? 0 : int.tryParse(de.group(5) ?? '') ?? 0,
      );
      return dt.millisecondsSinceEpoch;
    }
    final parsed = DateTime.tryParse(s);
    if (parsed != null) {
      final local = parsed.toLocal();
      return (dateOnly ? DateTime(local.year, local.month, local.day) : local)
          .millisecondsSinceEpoch;
    }
    return null;
  }

  /// Ready-to-copy prompt instructing an AI to output cleanly importable Markdown.
  static String aiPrompt(String localeCode) {
    if (localeCode.startsWith('de')) {
      return '''Bereite den folgenden Kommunikationsverlauf als eine einzige Markdown-Datei mit YAML-Frontmatter für den Import in meine Vorgangs-App auf.

Halte dich exakt an diese Struktur (ohne zusätzlichen Text davor oder danach):

---
title: <Kurzer, klarer Titel des Vorgangs>
status: <actionNeeded | waiting | deadline | closed>
contacts:
  - <Kontakt 1, z.B. Hausverwaltung Müller>
  - <Kontakt 2, z.B. Vermieter>
  - <Optional CC: Mieterverein>
reference: <Aktenzeichen / Ticket-Nr. oder leer lassen>
deadline: <YYYY-MM-DD oder weglassen>
next_step: <Konkreter nächster Schritt>
tags:
  - <Stichwort 1>
  - <Stichwort 2>
---

## Stand

<Kurze, präzise Zusammenfassung wo wir aktuell stehen. Markdown (Listen, Fettschrift, Checkboxes) ist erlaubt.>

## Verlauf

### YYYY-MM-DD HH:MM | <outgoing|incoming|call|note> | <email|letter|phone|chat|inPerson|other> | <Kurzer Betreff>
Participants: <Empfänger/Absender/CC kommagetrennt>

<Wichtige Inhalte, Zusagen, Fristen oder relevante Zitate in Markdown.>

Regeln:
- Einträge chronologisch sortieren (ältester zuerst).
- Wenn keine Uhrzeit bekannt ist, nur `YYYY-MM-DD` verwenden.
- `outgoing` = von mir gesendet, `incoming` = erhalten, `call` = Telefonat/Termin, `note` = interne Notiz.
- Alle wichtigen Fakten, Datumsangaben, Fristen und Empfänger/CC vollständig übernehmen.

Hier ist mein Material:''';
    }

    return '''Format the following correspondence as a single Markdown document with YAML frontmatter so I can import it into my Case Log app.

Follow this exact structure (no extra prose before or after):

---
title: <Short, clear case title>
status: <actionNeeded | waiting | deadline | closed>
contacts:
  - <Contact 1, e.g. Property Management>
  - <Contact 2, e.g. Landlord>
  - <Optional CC: Tenants Union>
reference: <Reference / ticket ID or omit>
deadline: <YYYY-MM-DD or omit>
next_step: <Concrete next action>
tags:
  - <tag1>
  - <tag2>
---

## Summary

<Concise summary of where things stand right now. Markdown (lists, bold, checkboxes) is allowed.>

## Timeline

### YYYY-MM-DD HH:MM | <outgoing|incoming|call|note> | <email|letter|phone|chat|inPerson|other> | <Short subject>
Participants: <Comma-separated recipients/senders/CC>

<Key facts, commitments, deadlines or relevant quotes in Markdown.>

Rules:
- Sort entries chronologically (oldest first).
- If no time is known, use `YYYY-MM-DD` only.
- `outgoing` = sent by me, `incoming` = received, `call` = call/meeting, `note` = internal note.
- Preserve all key facts, dates, deadlines and recipients/CC.

Here is my material:''';
  }

  /// Ready-to-copy prompt instructing an AI to output only NEW entries and
  /// changed fields for appending to an existing case.
  static String appendAiPrompt(String localeCode, {CaseRecord? target}) {
    final contactsLine = target != null && target.contacts.isNotEmpty
        ? target.contacts.join(', ')
        : null;
    if (localeCode.startsWith('de')) {
      final header = target != null
          ? 'Erstelle ein Update für meinen bestehenden Vorgang „${target.title}“'
          : 'Erstelle ein Update für meinen bestehenden Vorgang';
      final contactsNote = contactsLine != null
          ? '\n- Bekannte Kontakte (konsistent benennen): $contactsLine'
          : '';
      return '''$header als Markdown für den Append-Import in meine Vorgangs-App.

Gib NUR geänderte Felder und NUR die NEUEN Einträge aus (keine alten Einträge wiederholen, kein Text davor/danach):

---
status: <actionNeeded | waiting | deadline | closed — nur falls geändert>
deadline: <YYYY-MM-DD — nur falls neu/geändert>
next_step: <Konkreter nächster Schritt — nur falls geändert>
---

## Stand

<Optional: aktualisierte Zusammenfassung wo wir jetzt stehen — weglassen falls unverändert.>

## Verlauf

### YYYY-MM-DD HH:MM | <outgoing|incoming|call|note> | <email|letter|phone|chat|inPerson|other> | <Kurzer Betreff>
Participants: <Empfänger/Absender/CC kommagetrennt>

<Wichtige Inhalte, Zusagen, Fristen oder Zitate in Markdown.>

Regeln:
- Nur neue Ereignisse aufnehmen (älteste neue zuerst).
- Wenn keine Uhrzeit bekannt ist, nur `YYYY-MM-DD` verwenden.
- Unveränderte Frontmatter-Felder einfach weglassen.$contactsNote

Hier ist das neue Material:''';
    }

    final header = target != null
        ? 'Prepare an update for my existing case "${target.title}"'
        : 'Prepare an update for my existing case';
    final contactsNote = contactsLine != null
        ? '\n- Known contacts (keep naming consistent): $contactsLine'
        : '';
    return '''$header as Markdown for appending in my Case Log app.

Output ONLY changed fields and ONLY the NEW entries (do not repeat previous entries, no prose before or after):

---
status: <actionNeeded | waiting | deadline | closed — only if changed>
deadline: <YYYY-MM-DD — only if new/changed>
next_step: <Concrete next action — only if changed>
---

## Summary

<Optional: updated summary of where things stand now — omit if unchanged.>

## Timeline

### YYYY-MM-DD HH:MM | <outgoing|incoming|call|note> | <email|letter|phone|chat|inPerson|other> | <Short subject>
Participants: <Comma-separated recipients/senders/CC>

<Key facts, commitments, deadlines or quotes in Markdown.>

Rules:
- Include only new events (oldest new first).
- If no time is known, use `YYYY-MM-DD` only.
- Omit frontmatter fields that did not change.$contactsNote

Here is the new material:''';
  }
}
