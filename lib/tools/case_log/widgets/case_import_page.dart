import 'dart:async';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/tools/case_log/case_log_colors.dart';
import 'package:tool_lab/tools/case_log/case_log_import.dart';
import 'package:tool_lab/tools/case_log/case_log_state.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
import 'package:tool_lab/tools/case_log/widgets/case_status_chip.dart';
import 'package:tool_lab/widgets/readable_width.dart';
import 'package:tool_lab/widgets/tv_file_picker_dialog.dart';
import 'package:tool_lab/widgets/unsaved_changes_dialog.dart';

class CaseImportPage extends StatefulWidget {
  const CaseImportPage({super.key});

  static Future<CaseRecord?> push(BuildContext context) =>
      Navigator.of(context).push<CaseRecord>(
        MaterialPageRoute(builder: (_) => const CaseImportPage()),
      );

  @override
  State<CaseImportPage> createState() => _CaseImportPageState();
}

class _CaseImportPageState extends State<CaseImportPage> with DisposeCleanup {
  late final TextEditingController _input = TextEditingController();
  CaseImportResult? _preview;
  bool _importing = false;
  Timer? _reparseDebounce;

  @override
  void initState() {
    super.initState();
    onDispose(_input.dispose);
    onDispose(() => _reparseDebounce?.cancel());
  }

  void _scheduleReparse() {
    _reparseDebounce?.cancel();
    _reparseDebounce = Timer(const Duration(milliseconds: 200), () {
      if (mounted) _reparse();
    });
  }

  void _reparse() {
    _reparseDebounce?.cancel();
    final text = _input.text.trim();
    setState(() {
      _preview = text.isEmpty ? null : CaseLogImport.parseMarkdown(_input.text);
    });
  }

  Future<void> _loadFile() async {
    final file = await TvFilePickerDialog.openSingleFile(
      context,
      acceptedTypeGroups: const [
        XTypeGroup(label: 'Markdown', extensions: ['md', 'markdown', 'txt']),
      ],
    );
    if (file == null || !mounted) return;
    final content = await file.readAsString();
    if (!mounted) return;
    _input.text = content;
    _reparse();
  }

  Future<void> _pasteClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text;
    if (text == null || text.trim().isEmpty || !mounted) return;
    _input.text = text;
    _reparse();
  }

  Future<void> _copyPrompt() async {
    final l10n = AppLocalizations.of(context);
    final prompt = CaseLogImport.aiPrompt(l10n.localeName);
    await Clipboard.setData(ClipboardData(text: prompt));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.caseLogImportPromptCopied)));
  }

  Future<void> _import() async {
    if (_importing) return;
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final raw = _input.text.trim();
    if (raw.isEmpty) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.caseLogImportEmptyError)),
      );
      return;
    }
    final parsed = CaseLogImport.parseMarkdown(_input.text);
    if (!parsed.isValid) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.caseLogImportNoTitleError)),
      );
      return;
    }

    setState(() => _importing = true);
    try {
      final state = context.read<CaseLogState>();
      final created = await state.createCase(
        title: parsed.title,
        contacts: parsed.contacts,
        reference: parsed.reference,
        status: parsed.status,
        summary: parsed.summary,
        nextStep: parsed.nextStep,
        deadlineAt: parsed.deadlineAt,
        tags: parsed.tags,
      );
      for (final e in parsed.entries) {
        await state.addEntry(
          caseId: created.shortId,
          occurredAt: e.occurredAt,
          direction: e.direction,
          channel: e.channel,
          title: e.title,
          body: e.body,
          participants: e.participants,
        );
      }
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            l10n.caseLogImportSuccessSnack(
              created.title,
              parsed.entries.length,
            ),
          ),
        ),
      );
      Navigator.of(context).pop(created);
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  bool get _hasChanges => _input.text.trim().isNotEmpty && !_importing;

  Future<void> _handleBack() async {
    if (_importing) return;
    if (!_hasChanges) {
      Navigator.of(context).pop();
      return;
    }
    final l10n = AppLocalizations.of(context);
    final action = await UnsavedChangesDialog.show(
      context,
      canSave: _preview?.isValid ?? false,
      saveLabel: l10n.caseLogImportButton,
    );
    if (!mounted) return;
    switch (action) {
      case UnsavedChangesAction.discard:
        Navigator.of(context).pop();
      case UnsavedChangesAction.save:
        await _import();
      case UnsavedChangesAction.keepEditing:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final canImport = !_importing && (_preview?.isValid ?? false);
    final promptText = CaseLogImport.aiPrompt(l10n.localeName);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _handleBack();
      },
      child: Scaffold(
      appBar: AppBar(
        title: Text(l10n.caseLogImportTitle),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton(
              onPressed: canImport ? _import : null,
              child: _importing
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(l10n.caseLogImportButton),
            ),
          ),
        ],
      ),
      body: ReadableScrollPadding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
        builder: (context, padding) => ListView(
          padding: padding,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.tonalIcon(
                  onPressed: _loadFile,
                  icon: const Icon(Icons.file_open_outlined, size: 18),
                  label: Text(l10n.caseLogImportLoadFile),
                ),
                OutlinedButton.icon(
                  onPressed: _pasteClipboard,
                  icon: const Icon(Icons.content_paste, size: 18),
                  label: Text(l10n.caseLogImportPaste),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _input,
              minLines: 8,
              maxLines: 14,
              onChanged: (_) => _scheduleReparse(),
              style: theme.textTheme.bodySmall?.copyWith(
                fontFamily: 'monospace',
              ),
              decoration: InputDecoration(
                labelText: l10n.caseLogImportInputLabel,
                hintText: l10n.caseLogImportInputHint,
                alignLabelWithHint: true,
                border: const OutlineInputBorder(),
              ),
            ),
            if (_preview != null) ...[
              const SizedBox(height: 14),
              _ImportPreviewCard(result: _preview!),
            ],
            const SizedBox(height: 16),
            Material(
              color: scheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(14),
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                initiallyExpanded: _preview == null,
                leading: const Icon(
                  Icons.auto_awesome_outlined,
                  color: AppTheme.accentAmberLight,
                ),
                title: Text(
                  l10n.caseLogImportGuideTitle,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  l10n.caseLogImportGuideSubtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                children: [
                  Text(
                    l10n.caseLogImportFormatSummary,
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.caseLogImportAiPromptTitle,
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      FilledButton.tonalIcon(
                        onPressed: _copyPrompt,
                        icon: const Icon(Icons.copy, size: 16),
                        label: Text(l10n.caseLogImportCopyPrompt),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: scheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: SelectableText(
                      promptText,
                      style: theme.textTheme.bodySmall?.copyWith(
                        fontFamily: 'monospace',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}

class _ImportPreviewCard extends StatelessWidget {
  final CaseImportResult result;

  const _ImportPreviewCard({required this.result});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final dateFmt = DateFormat.yMMMd(l10n.localeName);
    final dtFmt = DateFormat.yMMMd(l10n.localeName).add_Hm();

    return Material(
      color: scheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  result.isValid
                      ? Icons.check_circle_outline
                      : Icons.error_outline,
                  size: 18,
                  color: result.isValid
                      ? AppTheme.statusGreen
                      : AppTheme.statusRed,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.caseLogImportPreviewTitle,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                CaseStatusBadge(status: result.status, compact: true),
              ],
            ),
            if (result.warning != null) ...[
              const SizedBox(height: 6),
              Text(
                result.warning!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.statusRed,
                ),
              ),
            ],
            if (!result.isValid) ...[
              const SizedBox(height: 6),
              Text(
                l10n.caseLogImportNoTitleError,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.statusRed,
                ),
              ),
            ] else ...[
              const SizedBox(height: 8),
              Text(
                result.title,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (result.contacts.isNotEmpty) ...[
                const SizedBox(height: 4),
                Text(
                  result.contacts.join(' · '),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
              if (result.reference.isNotEmpty || result.deadlineAt != null) ...[
                const SizedBox(height: 4),
                Text(
                  [
                    if (result.reference.isNotEmpty) result.reference,
                    if (result.deadlineAt != null)
                      l10n.caseLogDeadlineDue(
                        dateFmt.format(
                          DateTime.fromMillisecondsSinceEpoch(
                            result.deadlineAt!,
                          ),
                        ),
                      ),
                  ].join(' · '),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
              const SizedBox(height: 8),
              Text(
                l10n.caseLogEntryCount(result.entries.length),
                style: theme.textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (result.entries.isNotEmpty) ...[
                const SizedBox(height: 6),
                for (final e in result.entries.take(6))
                  Padding(
                    padding: const EdgeInsets.only(bottom: 4),
                    child: Row(
                      children: [
                        Icon(
                          caseDirectionIcon(e.direction),
                          size: 14,
                          color: CaseLogColors.forDirection(e.direction),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          dtFmt.format(
                            DateTime.fromMillisecondsSinceEpoch(e.occurredAt),
                          ),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            e.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
