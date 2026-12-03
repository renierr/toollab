import 'dart:io';
import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/helpers/mime_type_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/tools/case_log/case_log_export.dart';
import 'package:tool_lab/tools/case_log/case_log_state.dart';
import 'package:tool_lab/tools/case_log/models/case_attachment.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/widgets/case_status_chip.dart';
import 'package:tool_lab/widgets/responsive_alert_dialog.dart';
import 'package:tool_lab/widgets/tv_file_picker_dialog.dart';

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
  final List<PendingCaseAttachment> addedAttachments;
  final List<CaseAttachment> removedAttachments;

  const CaseEntryResult({
    required this.occurredAt,
    required this.direction,
    required this.channel,
    required this.title,
    required this.body,
    this.addedAttachments = const [],
    this.removedAttachments = const [],
  });
}

class CaseEntryDialog extends StatefulWidget {
  final CaseEntry? existing;
  final List<CaseAttachment> existingAttachments;

  const CaseEntryDialog({
    super.key,
    this.existing,
    this.existingAttachments = const [],
  });

  static Future<CaseEntryResult?> show(
    BuildContext context, {
    CaseEntry? existing,
    List<CaseAttachment> existingAttachments = const [],
  }) => showDialog<CaseEntryResult>(
    context: context,
    builder: (_) => CaseEntryDialog(
      existing: existing,
      existingAttachments: existingAttachments,
    ),
  );

  @override
  State<CaseEntryDialog> createState() => _CaseEntryDialogState();
}

class _CaseEntryDialogState extends State<CaseEntryDialog> with DisposeCleanup {
  late final TextEditingController _title;
  late final TextEditingController _body;
  late CaseEntryDirection _direction;
  late CaseEntryChannel _channel;
  late DateTime _occurredAt;
  late List<CaseAttachment> _keptAttachments;
  final List<CaseAttachment> _removedAttachments = [];
  final List<PendingCaseAttachment> _addedAttachments = [];
  String? _titleError;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _title = TextEditingController(text: e?.title ?? '');
    _body = TextEditingController(text: e?.body ?? '');
    _direction = e?.direction ?? CaseEntryDirection.outgoing;
    _channel = e?.channel ?? CaseEntryChannel.email;
    _occurredAt = e?.occurred ?? DateTime.now();
    _keptAttachments = [...widget.existingAttachments];
    onDispose(_title.dispose);
    onDispose(_body.dispose);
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
    final files = await TvFilePickerDialog.openMultipleFiles(context);
    for (final file in files) {
      await _addXFile(file);
    }
  }

  Future<void> _takePhoto() async {
    final photo = await ImagePicker().pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
      maxWidth: 2560,
    );
    if (photo != null) await _addXFile(photo);
  }

  Future<void> _addXFile(XFile file) async {
    final bytes = await file.readAsBytes();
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
    Navigator.of(context).pop(
      CaseEntryResult(
        occurredAt: _occurredAt.millisecondsSinceEpoch,
        direction: _direction,
        channel: _channel,
        title: _title.text.trim(),
        body: _body.text.trim(),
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

    return ResponsiveAlertDialog(
      scrollable: true,
      title: Text(
        widget.existing == null ? l10n.caseLogAddEntry : l10n.caseLogEditEntry,
      ),
      content: SizedBox(
        width: 480,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.caseLogEntryDirection, style: theme.textTheme.labelMedium),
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
            const SizedBox(height: 12),
            Text(l10n.caseLogEntryChannel, style: theme.textTheme.labelMedium),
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
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: _pickDateTime,
                icon: const Icon(Icons.schedule, size: 18),
                label: Text(dtFmt.format(_occurredAt)),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _title,
              autofocus: widget.existing == null,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.caseLogEntrySubject,
                hintText: l10n.caseLogEntrySubjectHint,
                errorText: _titleError,
              ),
              onChanged: (_) {
                if (_titleError != null) setState(() => _titleError = null);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _body,
              maxLines: 6,
              minLines: 3,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.caseLogEntryBody,
                hintText: l10n.caseLogEntryBodyHint,
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 14),
            Text(l10n.caseLogAttachments, style: theme.textTheme.labelMedium),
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
            if (_keptAttachments.isNotEmpty || _addedAttachments.isNotEmpty) ...[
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
                      label: Text(
                        att.name,
                        overflow: TextOverflow.ellipsis,
                      ),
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
                      label: Text(
                        att.name,
                        overflow: TextOverflow.ellipsis,
                      ),
                      onDeleted: () =>
                          setState(() => _addedAttachments.remove(att)),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.commonSave)),
      ],
    );
  }
}
