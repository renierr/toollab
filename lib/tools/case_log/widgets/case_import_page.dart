import 'dart:async';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/helpers/debug_log.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/tools/case_log/case_log_colors.dart';
import 'package:tool_lab/tools/case_log/case_log_export.dart';
import 'package:tool_lab/tools/case_log/case_log_import.dart';
import 'package:tool_lab/tools/case_log/case_log_state.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
import 'package:tool_lab/tools/case_log/widgets/case_status_chip.dart';
import 'package:tool_lab/widgets/readable_width.dart';
import 'package:tool_lab/widgets/tv_file_picker_dialog.dart';
import 'package:tool_lab/widgets/unsaved_changes_dialog.dart';

class CaseImportPage extends StatefulWidget {
  final CaseRecord? targetCase;

  const CaseImportPage({super.key, this.targetCase});

  static Future<CaseRecord?> push(
    BuildContext context, {
    CaseRecord? targetCase,
  }) => Navigator.of(context).push<CaseRecord>(
    MaterialPageRoute(builder: (_) => CaseImportPage(targetCase: targetCase)),
  );

  @override
  State<CaseImportPage> createState() => _CaseImportPageState();
}

class _CaseImportPageState extends State<CaseImportPage> with DisposeCleanup {
  late final TextEditingController _input = TextEditingController();
  CaseImportResult? _preview;
  bool _importing = false;
  bool _updateSummary = true;
  bool _updateMetadata = true;
  Timer? _reparseDebounce;

  bool get _isAppend => widget.targetCase != null;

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

  ({List<ImportedCaseEntry> added, int skipped}) _dedupPreview(
    CaseImportResult parsed,
  ) {
    final target = widget.targetCase;
    if (target == null) return (added: parsed.entries, skipped: 0);
    final existing = context.read<CaseLogState>().entriesFor(target.shortId);
    return CaseLogImport.deduplicateEntries(parsed.entries, existing);
  }

  bool _canApply(CaseImportResult? parsed) {
    if (parsed == null) return false;
    if (!_isAppend) return parsed.isValid;
    final dedup = _dedupPreview(parsed);
    return dedup.added.isNotEmpty ||
        (_updateSummary && parsed.hasSummary) ||
        (_updateMetadata && parsed.hasMetadataUpdates);
  }

  Future<void> _loadFile() async {
    try {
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
    } catch (e) {
      errorLog('[CaseImportPage] load file failed: $e');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.caseLogFileReadError('$e'))));
    }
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
    final prompt = _isAppend
        ? CaseLogImport.appendAiPrompt(
            l10n.localeName,
            target: widget.targetCase,
          )
        : CaseLogImport.aiPrompt(l10n.localeName);
    await Clipboard.setData(ClipboardData(text: prompt));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.caseLogImportPromptCopied)));
  }

  Future<void> _copyFullAiContext() async {
    final target = widget.targetCase;
    if (target == null) return;
    final l10n = AppLocalizations.of(context);
    final state = context.read<CaseLogState>();
    final text = CaseLogExport.buildAiContext(
      record: target,
      entries: state.entriesFor(target.shortId, newestFirst: false),
      attachments: state.attachmentsForCase(target.shortId),
      l10n: l10n,
    );
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.caseLogAiContextCopied)));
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
    if (!_canApply(parsed)) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            _isAppend
                ? l10n.caseLogAppendNothingError
                : l10n.caseLogImportNoTitleError,
          ),
        ),
      );
      return;
    }

    setState(() => _importing = true);
    try {
      final state = context.read<CaseLogState>();
      if (_isAppend) {
        final result = await state.appendToCase(
          caseId: widget.targetCase!.shortId,
          parsed: parsed,
          updateSummary: _updateSummary,
          updateMetadata: _updateMetadata,
        );
        if (!mounted || result == null) return;
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              l10n.caseLogAppendSuccessSnack(
                result.record.title,
                result.addedCount,
              ),
            ),
          ),
        );
        Navigator.of(context).pop(result.record);
      } else {
        final created = await state.importCase(parsed);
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
      }
    } catch (e) {
      errorLog('[CaseImportPage] import failed: $e');
      if (mounted) {
        messenger.showSnackBar(
          SnackBar(content: Text('${l10n.commonError}: $e')),
        );
      }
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
      canSave: _canApply(_preview),
      saveLabel: _isAppend
          ? l10n.caseLogAppendButton
          : l10n.caseLogImportButton,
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
    final canImport = !_importing && _canApply(_preview);
    final promptText = _isAppend
        ? CaseLogImport.appendAiPrompt(
            l10n.localeName,
            target: widget.targetCase,
          )
        : CaseLogImport.aiPrompt(l10n.localeName);
    final dedup = _preview == null ? null : _dedupPreview(_preview!);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _handleBack();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            _isAppend ? l10n.caseLogAppendTitle : l10n.caseLogImportTitle,
          ),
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
                    : Text(
                        _isAppend
                            ? l10n.caseLogAppendButton
                            : l10n.caseLogImportButton,
                      ),
              ),
            ),
          ],
        ),
        body: ReadableScrollPadding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
          builder: (context, padding) => ListView(
            padding: padding,
            children: [
              if (widget.targetCase != null) ...[
                Material(
                  color: scheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.topic_outlined,
                          size: 18,
                          color: AppTheme.accentAmberLight,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            widget.targetCase!.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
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
                  if (_isAppend)
                    OutlinedButton.icon(
                      onPressed: _copyFullAiContext,
                      icon: const Icon(Icons.auto_awesome_outlined, size: 18),
                      label: Text(l10n.caseLogAiContextCopy),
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
                _ImportPreviewCard(
                  result: _preview!,
                  isAppend: _isAppend,
                  canApply: canImport,
                  addedEntries: dedup!.added,
                  skippedDuplicates: dedup.skipped,
                  updateSummary: _updateSummary,
                  updateMetadata: _updateMetadata,
                  onUpdateSummaryChanged: (v) =>
                      setState(() => _updateSummary = v),
                  onUpdateMetadataChanged: (v) =>
                      setState(() => _updateMetadata = v),
                ),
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
                    _isAppend
                        ? l10n.caseLogAppendGuideSubtitle
                        : l10n.caseLogImportGuideSubtitle,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  children: [
                    Text(
                      _isAppend
                          ? l10n.caseLogAppendFormatSummary
                          : l10n.caseLogImportFormatSummary,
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
  final bool isAppend;
  final bool canApply;
  final List<ImportedCaseEntry> addedEntries;
  final int skippedDuplicates;
  final bool updateSummary;
  final bool updateMetadata;
  final ValueChanged<bool> onUpdateSummaryChanged;
  final ValueChanged<bool> onUpdateMetadataChanged;

  const _ImportPreviewCard({
    required this.result,
    required this.isAppend,
    required this.canApply,
    required this.addedEntries,
    required this.skippedDuplicates,
    required this.updateSummary,
    required this.updateMetadata,
    required this.onUpdateSummaryChanged,
    required this.onUpdateMetadataChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final dateFmt = DateFormat.yMMMd(l10n.localeName);
    final dtFmt = DateFormat.yMMMd(l10n.localeName).add_Hm();
    final valid = isAppend ? canApply : result.isValid;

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
                  valid ? Icons.check_circle_outline : Icons.error_outline,
                  size: 18,
                  color: valid ? AppTheme.statusGreen : AppTheme.statusRed,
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
                if (!isAppend || result.hasStatus)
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
            if (!valid) ...[
              const SizedBox(height: 6),
              Text(
                isAppend
                    ? l10n.caseLogAppendNothingError
                    : l10n.caseLogImportNoTitleError,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.statusRed,
                ),
              ),
            ] else ...[
              if (!isAppend) ...[
                const SizedBox(height: 8),
                Text(
                  result.title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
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
              if (isAppend && result.hasSummary)
                CheckboxListTile(
                  value: updateSummary,
                  onChanged: (v) => onUpdateSummaryChanged(v ?? false),
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    l10n.caseLogAppendUpdateSummary,
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              if (isAppend && result.hasMetadataUpdates)
                CheckboxListTile(
                  value: updateMetadata,
                  onChanged: (v) => onUpdateMetadataChanged(v ?? false),
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    l10n.caseLogAppendUpdateMeta,
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    isAppend
                        ? l10n.caseLogAppendNewEntries(addedEntries.length)
                        : l10n.caseLogEntryCount(addedEntries.length),
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (skippedDuplicates > 0)
                    Text(
                      '· ${l10n.caseLogAppendDuplicatesSkipped(skippedDuplicates)}',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
              if (addedEntries.isNotEmpty) ...[
                const SizedBox(height: 6),
                for (final e in addedEntries.take(6))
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
