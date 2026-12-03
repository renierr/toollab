import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show listEquals;
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/helpers/debug_log.dart';
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/helpers/mime_type_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/tools/case_log/case_log_export.dart';
import 'package:tool_lab/tools/case_log/case_log_state.dart';
import 'package:tool_lab/tools/case_log/models/case_attachment.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/widgets/case_status_chip.dart';
import 'package:tool_lab/widgets/markdown_editor_field.dart';
import 'package:tool_lab/widgets/markdown_text_editing_controller.dart';
import 'package:tool_lab/widgets/readable_width.dart';
import 'package:tool_lab/widgets/tv_file_picker_dialog.dart';
import 'package:tool_lab/widgets/unsaved_changes_dialog.dart';

class PendingCaseAttachment {
  final String name;
  final String mimeType;
  final Uint8List data;

  const PendingCaseAttachment({
    required this.name,
    required this.mimeType,
    required this.data,
  });
}

class CaseEntryResult {
  final int occurredAt;
  final CaseEntryDirection direction;
  final CaseEntryChannel channel;
  final String title;
  final String body;
  final List<String> participants;
  final List<PendingCaseAttachment> addedAttachments;
  final List<CaseAttachment> removedAttachments;

  const CaseEntryResult({
    required this.occurredAt,
    required this.direction,
    required this.channel,
    required this.title,
    required this.body,
    this.participants = const [],
    this.addedAttachments = const [],
    this.removedAttachments = const [],
  });
}

class CaseEntryEditPage extends StatefulWidget {
  final CaseEntry? existing;
  final List<CaseAttachment> existingAttachments;
  final List<String> suggestedContacts;
  final String? initialTitle;

  const CaseEntryEditPage({
    super.key,
    this.existing,
    this.existingAttachments = const [],
    this.suggestedContacts = const [],
    this.initialTitle,
  });

  static Future<CaseEntryResult?> push(
    BuildContext context, {
    CaseEntry? existing,
    List<CaseAttachment> existingAttachments = const [],
    List<String> suggestedContacts = const [],
    String? initialTitle,
  }) => Navigator.of(context).push<CaseEntryResult>(
    MaterialPageRoute(
      builder: (_) => CaseEntryEditPage(
        existing: existing,
        existingAttachments: existingAttachments,
        suggestedContacts: suggestedContacts,
        initialTitle: initialTitle,
      ),
    ),
  );

  @override
  State<CaseEntryEditPage> createState() => _CaseEntryEditPageState();
}

class _CaseEntryEditPageState extends State<CaseEntryEditPage>
    with DisposeCleanup {
  late final TextEditingController _title;
  late final MarkdownTextEditingController _body;
  late final TextEditingController _participantInput;
  late CaseEntryDirection _direction;
  late CaseEntryChannel _channel;
  late DateTime _occurredAt;
  late List<String> _participants;
  late List<CaseAttachment> _keptAttachments;
  final List<CaseAttachment> _removedAttachments = [];
  final List<PendingCaseAttachment> _addedAttachments = [];
  String? _titleError;
  late final String _initialTitle;
  late final String _initialBody;
  late final CaseEntryDirection _initialDirection;
  late final CaseEntryChannel _initialChannel;
  late final DateTime _initialOccurredAt;
  late final List<String> _initialParticipants;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _initialTitle = e?.title ?? widget.initialTitle ?? '';
    _initialBody = e?.body ?? '';
    _initialDirection = e?.direction ?? CaseEntryDirection.outgoing;
    _initialChannel = e?.channel ?? CaseEntryChannel.email;
    _initialOccurredAt = e?.occurred ?? DateTime.now();
    _initialParticipants = [...?e?.participants];
    _title = TextEditingController(text: _initialTitle);
    _body = MarkdownTextEditingController(
      text: _initialBody,
      accentColor: AppTheme.accentAmberLight,
    );
    _participantInput = TextEditingController();
    _direction = _initialDirection;
    _channel = _initialChannel;
    _occurredAt = _initialOccurredAt;
    _participants = [..._initialParticipants];
    _keptAttachments = [...widget.existingAttachments];
    onDispose(_title.dispose);
    onDispose(_body.dispose);
    onDispose(_participantInput.dispose);
  }

  bool get _hasChanges =>
      _title.text != _initialTitle ||
      _body.text != _initialBody ||
      _participantInput.text.trim().isNotEmpty ||
      _direction != _initialDirection ||
      _channel != _initialChannel ||
      _occurredAt != _initialOccurredAt ||
      !listEquals(_participants, _initialParticipants) ||
      _addedAttachments.isNotEmpty ||
      _removedAttachments.isNotEmpty;

  Future<void> _handleBack() async {
    if (!_hasChanges) {
      Navigator.of(context).pop();
      return;
    }
    final action = await UnsavedChangesDialog.show(context);
    if (!mounted) return;
    switch (action) {
      case UnsavedChangesAction.discard:
        Navigator.of(context).pop();
      case UnsavedChangesAction.save:
        _submit();
      case UnsavedChangesAction.keepEditing:
        break;
    }
  }

  void _toggleParticipant(String contact) {
    setState(() {
      if (_participants.contains(contact)) {
        _participants.remove(contact);
      } else {
        _participants.add(contact);
      }
    });
  }

  void _addCustomParticipant() {
    final value = _participantInput.text.trim();
    if (value.isEmpty) return;
    if (!_participants.contains(value)) {
      setState(() => _participants.add(value));
    }
    _participantInput.clear();
  }

  Future<void> _pickDateTime() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _occurredAt,
      firstDate: DateTime(now.year - 20),
      lastDate: DateTime(now.year + 5),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_occurredAt),
    );
    if (!mounted) return;
    setState(() {
      _occurredAt = DateTime(
        date.year,
        date.month,
        date.day,
        time?.hour ?? _occurredAt.hour,
        time?.minute ?? _occurredAt.minute,
      );
    });
  }

  Future<void> _addFiles() async {
    try {
      final files = await TvFilePickerDialog.openMultipleFiles(context);
      for (final file in files) {
        await _addXFile(file);
      }
    } catch (e) {
      errorLog('[CaseEntryEditPage] file picker failed: $e');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.caseLogFileReadError('$e'))));
    }
  }

  Future<void> _takePhoto() async {
    try {
      final photo = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 2560,
      );
      if (photo != null) await _addXFile(photo);
    } catch (e) {
      errorLog('[CaseEntryEditPage] camera capture failed: $e');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.caseLogFileReadError('$e'))));
    }
  }

  Future<void> _addXFile(XFile file) async {
    final Uint8List bytes;
    try {
      bytes = await file.readAsBytes();
    } catch (e) {
      errorLog('[CaseEntryEditPage] reading attachment failed: $e');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.caseLogFileReadError('$e'))));
      return;
    }
    if (!mounted) return;
    if (bytes.length > CaseLogState.maxAttachmentBytes) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n.caseLogAttachmentTooLarge(
              FormatHelper.fileSize(CaseLogState.maxAttachmentBytes),
            ),
          ),
        ),
      );
      return;
    }
    final mime = file.mimeType?.isNotEmpty == true
        ? file.mimeType!
        : MimeTypeHelper.getMimeType(file.name, bytes: bytes.take(32).toList());
    setState(() {
      _addedAttachments.add(
        PendingCaseAttachment(name: file.name, mimeType: mime, data: bytes),
      );
    });
  }

  void _submit() {
    final l10n = AppLocalizations.of(context);
    if (_title.text.trim().isEmpty) {
      setState(() => _titleError = l10n.caseLogTitleRequired);
      return;
    }
    final pending = _participantInput.text.trim();
    final participants = [
      ..._participants,
      if (pending.isNotEmpty && !_participants.contains(pending)) pending,
    ];
    Navigator.of(context).pop(
      CaseEntryResult(
        occurredAt: _occurredAt.millisecondsSinceEpoch,
        direction: _direction,
        channel: _channel,
        title: _title.text.trim(),
        body: _body.text.trim(),
        participants: participants,
        addedAttachments: _addedAttachments,
        removedAttachments: _removedAttachments,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final dtFmt = DateFormat.yMMMd(l10n.localeName).add_Hm();
    final customParticipants = [
      for (final p in _participants)
        if (!widget.suggestedContacts.contains(p)) p,
    ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _handleBack();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.existing == null
                ? l10n.caseLogAddEntry
                : l10n.caseLogEditEntry,
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilledButton(
                onPressed: _submit,
                child: Text(l10n.commonSave),
              ),
            ),
          ],
        ),
        body: ReadableScrollPadding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
          builder: (context, padding) => ListView(
            padding: padding,
            children: [
              Text(
                l10n.caseLogEntryDirection,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final d in CaseEntryDirection.values)
                    ChoiceChip(
                      avatar: Icon(caseDirectionIcon(d), size: 16),
                      label: Text(CaseLogExport.directionLabel(d, l10n)),
                      selected: _direction == d,
                      onSelected: (_) => setState(() {
                        _direction = d;
                        if (d == CaseEntryDirection.call) {
                          _channel = CaseEntryChannel.phone;
                        } else if (d == CaseEntryDirection.note) {
                          _channel = CaseEntryChannel.other;
                        }
                      }),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                l10n.caseLogEntryChannel,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final c in CaseEntryChannel.values)
                    ChoiceChip(
                      avatar: Icon(caseChannelIcon(c), size: 15),
                      label: Text(CaseLogExport.channelLabel(c, l10n)),
                      selected: _channel == c,
                      onSelected: (_) => setState(() => _channel = c),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: _pickDateTime,
                  icon: const Icon(Icons.schedule, size: 18),
                  label: Text(dtFmt.format(_occurredAt)),
                ),
              ),
              const SizedBox(height: 16),
              Semantics(
                container: true,
                explicitChildNodes: true,
                child: TextField(
                  controller: _title,
                  autofocus:
                      widget.existing == null && widget.initialTitle == null,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    labelText: l10n.caseLogEntrySubject,
                    hintText: l10n.caseLogEntrySubjectHint,
                    errorText: _titleError,
                    border: const OutlineInputBorder(),
                  ),
                  onChanged: (_) {
                    if (_titleError != null) setState(() => _titleError = null);
                  },
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l10n.caseLogEntryParticipants,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              if (widget.suggestedContacts.isNotEmpty) ...[
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final contact in widget.suggestedContacts)
                      FilterChip(
                        label: Text(contact),
                        selected: _participants.contains(contact),
                        onSelected: (_) => _toggleParticipant(contact),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _participantInput,
                      textCapitalization: TextCapitalization.words,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => _addCustomParticipant(),
                      decoration: InputDecoration(
                        hintText: l10n.caseLogEntryParticipantsHint,
                        isDense: true,
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.tonalIcon(
                    onPressed: _addCustomParticipant,
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(l10n.caseLogAddContact),
                  ),
                ],
              ),
              if (customParticipants.isNotEmpty) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final p in customParticipants)
                      InputChip(
                        avatar: const Icon(Icons.person_outline, size: 16),
                        label: Text(p),
                        onDeleted: () =>
                            setState(() => _participants.remove(p)),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              MarkdownEditorField(
                controller: _body,
                label: l10n.caseLogEntryBody,
                hint: l10n.caseLogEntryBodyHint,
                minLines: 7,
                accentColor: AppTheme.accentAmberLight,
              ),
              const SizedBox(height: 16),
              Text(
                l10n.caseLogAttachments,
                style: theme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  OutlinedButton.icon(
                    onPressed: _addFiles,
                    icon: const Icon(Icons.attach_file, size: 18),
                    label: Text(l10n.caseLogAddFile),
                  ),
                  if (Platform.isAndroid)
                    OutlinedButton.icon(
                      onPressed: _takePhoto,
                      icon: const Icon(Icons.photo_camera_outlined, size: 18),
                      label: Text(l10n.caseLogTakePhoto),
                    ),
                ],
              ),
              if (_keptAttachments.isNotEmpty ||
                  _addedAttachments.isNotEmpty) ...[
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final att in _keptAttachments)
                      InputChip(
                        avatar: Icon(
                          att.isImage
                              ? Icons.image_outlined
                              : Icons.insert_drive_file_outlined,
                          size: 16,
                        ),
                        label: Text(att.name, overflow: TextOverflow.ellipsis),
                        onDeleted: () => setState(() {
                          _keptAttachments.remove(att);
                          _removedAttachments.add(att);
                        }),
                      ),
                    for (final att in _addedAttachments)
                      InputChip(
                        avatar: Icon(
                          att.mimeType.startsWith('image/')
                              ? Icons.image_outlined
                              : Icons.insert_drive_file_outlined,
                          size: 16,
                        ),
                        label: Text(att.name, overflow: TextOverflow.ellipsis),
                        onDeleted: () =>
                            setState(() => _addedAttachments.remove(att)),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
