import 'dart:convert';
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/helpers/file_save_helper.dart';
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/helpers/temp_file_manager.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/tools/case_log/case_log_colors.dart';
import 'package:tool_lab/tools/case_log/case_log_export.dart';
import 'package:tool_lab/tools/case_log/case_log_state.dart';
import 'package:tool_lab/tools/case_log/models/case_attachment.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
import 'package:tool_lab/tools/case_log/widgets/case_edit_page.dart';
import 'package:tool_lab/tools/case_log/widgets/case_entry_edit_page.dart';
import 'package:tool_lab/tools/case_log/widgets/case_status_chip.dart';
import 'package:tool_lab/tools/case_log/widgets/case_timeline_tile.dart';
import 'package:tool_lab/tools/todo/config.dart';
import 'package:tool_lab/tools/todo/models/todo_task.dart';
import 'package:tool_lab/tools/todo/todo_state.dart';
import 'package:tool_lab/widgets/confirm_action_dialog.dart';
import 'package:tool_lab/widgets/markdown_view.dart';

class CaseDetailPane extends StatefulWidget {
  final String caseId;
  final VoidCallback? onDeleted;

  const CaseDetailPane({super.key, required this.caseId, this.onDeleted});

  @override
  State<CaseDetailPane> createState() => _CaseDetailPaneState();
}

class _CaseDetailPaneState extends State<CaseDetailPane> with DisposeCleanup {
  late final TempFileScope _scope = TempFileManager.createScope();
  bool _exporting = false;

  @override
  void initState() {
    super.initState();
    onDispose(() => _scope.cleanTracked());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final todoState = context.read<TodoState>();
      if (!todoState.loaded) todoState.load();
    });
  }

  Future<void> _editCase(CaseRecord record) async {
    final result = await CaseEditPage.push(context, existing: record);
    if (result == null || !mounted) return;
    await context.read<CaseLogState>().updateCase(
      record.copyWith(
        title: result.title,
        contacts: result.contacts,
        reference: result.reference,
        status: result.status,
        summary: result.summary,
        nextStep: result.nextStep,
        deadlineAt: () => result.deadlineAt,
      ),
    );
  }

  Future<void> _deleteCase(CaseRecord record) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await ConfirmActionDialog.show(
      context: context,
      title: l10n.caseLogDeleteCase,
      message: l10n.caseLogDeleteCaseConfirm(record.title),
      cancelLabel: l10n.commonCancel,
      confirmLabel: l10n.commonDelete,
    );
    if (confirmed != true || !mounted) return;
    final todoState = context.read<TodoState>();
    final linked = todoState.tasksForCase(
      record.shortId,
      legacyLinkedId: record.linkedTodoId,
    );
    for (final t in linked) {
      await todoState.setCaseId(t, null);
    }
    if (!mounted) return;
    await context.read<CaseLogState>().deleteCase(record.shortId);
    widget.onDeleted?.call();
  }

  Future<void> _addEntry(
    CaseRecord record, {
    String? initialTitle,
    bool clearNextStepOnSave = false,
  }) async {
    final result = await CaseEntryEditPage.push(
      context,
      suggestedContacts: record.contacts,
      initialTitle: initialTitle,
    );
    if (result == null || !mounted) return;
    final state = context.read<CaseLogState>();
    final entry = await state.addEntry(
      caseId: record.shortId,
      occurredAt: result.occurredAt,
      direction: result.direction,
      channel: result.channel,
      title: result.title,
      body: result.body,
      participants: result.participants,
    );
    for (final att in result.addedAttachments) {
      await state.addAttachment(
        caseId: record.shortId,
        entryId: entry.shortId,
        name: att.name,
        mimeType: att.mimeType,
        data: att.data,
      );
    }
    if (clearNextStepOnSave) {
      final latest = state.caseById(record.shortId);
      if (latest != null) {
        await state.updateCase(latest.copyWith(nextStep: ''));
      }
    }
  }

  Future<void> _editEntry(CaseRecord record, CaseEntry entry) async {
    final state = context.read<CaseLogState>();
    final existingAtts = state.attachmentsForEntry(
      record.shortId,
      entry.shortId,
    );
    final result = await CaseEntryEditPage.push(
      context,
      existing: entry,
      existingAttachments: existingAtts,
      suggestedContacts: record.contacts,
    );
    if (result == null || !mounted) return;
    await state.updateEntry(
      entry.copyWith(
        occurredAt: result.occurredAt,
        direction: result.direction,
        channel: result.channel,
        title: result.title,
        body: result.body,
        participants: result.participants,
      ),
    );
    for (final removed in result.removedAttachments) {
      await state.deleteAttachment(removed);
    }
    for (final added in result.addedAttachments) {
      await state.addAttachment(
        caseId: record.shortId,
        entryId: entry.shortId,
        name: added.name,
        mimeType: added.mimeType,
        data: added.data,
      );
    }
  }

  Future<void> _deleteEntry(CaseEntry entry) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await ConfirmActionDialog.show(
      context: context,
      title: l10n.caseLogDeleteEntry,
      message: l10n.caseLogDeleteEntryConfirm,
      cancelLabel: l10n.commonCancel,
      confirmLabel: l10n.commonDelete,
    );
    if (confirmed != true || !mounted) return;
    await context.read<CaseLogState>().deleteEntry(entry);
  }

  Future<void> _openAttachment(CaseAttachment att) async {
    final state = context.read<CaseLogState>();
    final bytes = await state.loadAttachmentData(att.shortId);
    if (bytes == null || !mounted) return;
    final path = await _scope.createFile(att.name, bytes: bytes);
    if (!mounted) return;
    await FileSaveHelper.showOpenChooser(
      context: context,
      path: path,
      mimeType: att.mimeType,
    );
  }

  Future<void> _exportPdf(CaseRecord record) async {
    if (_exporting) return;
    final l10n = AppLocalizations.of(context);
    final state = context.read<CaseLogState>();
    setState(() => _exporting = true);
    try {
      final bytes = await CaseLogExport.buildPdf(
        record: record,
        entries: state.entriesFor(record.shortId, newestFirst: false),
        attachments: state.attachmentsForCase(record.shortId),
        loadBytes: state.loadAttachmentData,
        l10n: l10n,
      );
      if (!mounted) return;
      final name = '${CaseLogExport.sanitizeFileName(record.title)}.pdf';
      await FileSaveHelper.saveFile(
        context: context,
        suggestedName: name,
        bytes: bytes,
        acceptedTypeGroups: const [
          XTypeGroup(label: 'PDF', extensions: ['pdf']),
        ],
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.caseLogExportFailed('$e'))),
        );
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _exportMarkdown(CaseRecord record) async {
    if (_exporting) return;
    final l10n = AppLocalizations.of(context);
    final state = context.read<CaseLogState>();
    setState(() => _exporting = true);
    try {
      final md = CaseLogExport.buildMarkdown(
        record: record,
        entries: state.entriesFor(record.shortId, newestFirst: false),
        attachments: state.attachmentsForCase(record.shortId),
        l10n: l10n,
      );
      if (!mounted) return;
      final name = '${CaseLogExport.sanitizeFileName(record.title)}.md';
      await FileSaveHelper.saveFile(
        context: context,
        suggestedName: name,
        bytes: Uint8List.fromList(utf8.encode(md)),
        acceptedTypeGroups: const [
          XTypeGroup(label: 'Markdown', extensions: ['md']),
        ],
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.caseLogExportFailed('$e'))),
        );
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _createTodoFollowUp(CaseRecord record) async {
    final l10n = AppLocalizations.of(context);
    final todoState = context.read<TodoState>();
    final caseState = context.read<CaseLogState>();
    final title = record.nextStep.isNotEmpty
        ? record.nextStep
        : l10n.caseLogTodoPrefix(record.title);
    final task = await todoState.createFollowUpForCase(
      caseId: record.shortId,
      title: title,
      dueAt: record.deadlineAt,
      note: record.summary,
    );
    if (record.linkedTodoId == null) {
      await caseState.setLinkedTodoId(record, task.shortId);
    }
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.caseLogTodoCreatedSnack)));
  }

  Future<void> _openLinkedTodo(TodoTask task) async {
    final todoState = context.read<TodoState>();
    todoState.selectTask(task.shortId);
    if (!mounted) return;
    await context.push(TodoTool.config.route);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    context.select<CaseLogState, int>((s) => s.detailRevision);
    final state = context.read<CaseLogState>();
    final todoState = context.watch<TodoState>();
    final record = state.caseById(widget.caseId);
    if (record == null) {
      return Center(child: Text(l10n.caseLogMissing));
    }

    final entries = state.entriesFor(record.shortId);
    final caseFiles = state.unattachedCaseFiles(record.shortId);
    final linkedTasks = todoState.tasksForCase(
      record.shortId,
      legacyLinkedId: record.linkedTodoId,
    );
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
      children: [
        _HeaderRow(
          record: record,
          exporting: _exporting,
          onEdit: () => _editCase(record),
          onDelete: () => _deleteCase(record),
          onExportPdf: () => _exportPdf(record),
          onExportMarkdown: () => _exportMarkdown(record),
        ),
        const SizedBox(height: 10),
        _StatusStrip(
          current: record.status,
          onChanged: (s) => state.setStatus(record, s),
        ),
        const SizedBox(height: 12),
        _OverviewCard(
          record: record,
          onEdit: () => _editCase(record),
          onSummaryChanged: (md) =>
              state.updateCase(record.copyWith(summary: md)),
          onLogNextStep: record.nextStep.isEmpty
              ? null
              : () => _addEntry(
                  record,
                  initialTitle: record.nextStep,
                  clearNextStepOnSave: true,
                ),
        ),
        const SizedBox(height: 10),
        _TodoBridgeCard(
          tasks: linkedTasks,
          onCreate: () => _createTodoFollowUp(record),
          onToggle: todoState.toggleCompleted,
          onOpen: _openLinkedTodo,
        ),
        if (caseFiles.isNotEmpty) ...[
          const SizedBox(height: 10),
          _CaseFilesCard(
            files: caseFiles,
            onOpen: _openAttachment,
            onDelete: state.deleteAttachment,
          ),
        ],
        const SizedBox(height: 16),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.caseLogTimelineTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '(${entries.length})',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                OutlinedButton.icon(
                  onPressed: state.toggleSortOrder,
                  icon: Icon(
                    state.newestFirst
                        ? Icons.arrow_downward
                        : Icons.arrow_upward,
                    size: 16,
                  ),
                  label: Text(
                    state.newestFirst
                        ? l10n.caseLogSortNewest
                        : l10n.caseLogSortOldest,
                  ),
                ),
                FilledButton.icon(
                  onPressed: () => _addEntry(record),
                  icon: const Icon(Icons.add, size: 18),
                  label: Text(l10n.caseLogAddEntry),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (entries.isEmpty)
          Material(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(
                    Icons.history_edu_outlined,
                    size: 36,
                    color: scheme.onSurfaceVariant.withValues(alpha: 0.7),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.caseLogTimelineEmpty,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          )
        else
          for (var i = 0; i < entries.length; i++)
            CaseTimelineTile(
              entry: entries[i],
              attachments: state.attachmentsForEntry(
                record.shortId,
                entries[i].shortId,
              ),
              isFirst: i == 0,
              isLast: i == entries.length - 1,
              onEdit: () => _editEntry(record, entries[i]),
              onDelete: () => _deleteEntry(entries[i]),
              onBodyUpdated: (md) =>
                  state.updateEntry(entries[i].copyWith(body: md)),
              onOpenAttachment: _openAttachment,
            ),
      ],
    );
  }
}

class _HeaderRow extends StatelessWidget {
  final CaseRecord record;
  final bool exporting;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onExportPdf;
  final VoidCallback onExportMarkdown;

  const _HeaderRow({
    required this.record,
    required this.exporting,
    required this.onEdit,
    required this.onDelete,
    required this.onExportPdf,
    required this.onExportMarkdown,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    record.title,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (record.reference.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      record.reference,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (exporting)
              const Padding(
                padding: EdgeInsets.all(12),
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              )
            else
              PopupMenuButton<String>(
                icon: const Icon(Icons.ios_share_outlined),
                tooltip: l10n.caseLogExportPdf,
                onSelected: (v) {
                  if (v == 'pdf') onExportPdf();
                  if (v == 'md') onExportMarkdown();
                },
                itemBuilder: (_) => [
                  PopupMenuItem(
                    value: 'pdf',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.picture_as_pdf_outlined),
                      title: Text(l10n.caseLogExportPdf),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'md',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.description_outlined),
                      title: Text(l10n.caseLogExportMarkdown),
                    ),
                  ),
                ],
              ),
            IconButton(
              icon: const Icon(Icons.edit_outlined),
              tooltip: l10n.caseLogEditCase,
              onPressed: onEdit,
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline),
              tooltip: l10n.caseLogDeleteCase,
              onPressed: onDelete,
            ),
          ],
        ),
        if (record.contacts.isNotEmpty) ...[
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final contact in record.contacts)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.person_outline,
                        size: 14,
                        color: scheme.onSurfaceVariant,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        contact,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _StatusStrip extends StatelessWidget {
  final CaseStatus current;
  final ValueChanged<CaseStatus> onChanged;

  const _StatusStrip({required this.current, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final status in CaseStatus.values)
          ChoiceChip(
            avatar: Icon(
              caseStatusIcon(status),
              size: 16,
              color: current == status
                  ? CaseLogColors.forStatus(status)
                  : Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            label: Text(CaseLogExport.statusLabel(status, l10n)),
            selected: current == status,
            onSelected: (_) => onChanged(status),
          ),
      ],
    );
  }
}

class _OverviewCard extends StatelessWidget {
  final CaseRecord record;
  final VoidCallback onEdit;
  final ValueChanged<String> onSummaryChanged;
  final VoidCallback? onLogNextStep;

  const _OverviewCard({
    required this.record,
    required this.onEdit,
    required this.onSummaryChanged,
    this.onLogNextStep,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final dateFmt = DateFormat.yMMMd(l10n.localeName);
    final overdue = record.isOverdue(DateTime.now());

    return Material(
      color: scheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.summarize_outlined, size: 18, color: scheme.primary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l10n.caseLogFieldSummary,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (record.deadline != null)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: (overdue ? AppTheme.statusRed : scheme.primary)
                          .withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      overdue
                          ? l10n.caseLogDeadlineOverdue(
                              dateFmt.format(record.deadline!),
                            )
                          : l10n.caseLogDeadlineDue(
                              dateFmt.format(record.deadline!),
                            ),
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: overdue ? AppTheme.statusRed : scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                IconButton(
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  tooltip: l10n.caseLogEditCase,
                  onPressed: onEdit,
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            const SizedBox(height: 6),
            if (record.summary.isNotEmpty)
              MarkdownView(
                data: record.summary,
                accentColor: AppTheme.accentAmberLight,
                onCheckboxToggled: onSummaryChanged,
              )
            else
              InkWell(
                onTap: onEdit,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    l10n.caseLogFieldSummaryHint,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ),
            if (record.nextStep.isNotEmpty) ...[
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: scheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.arrow_forward,
                          size: 16,
                          color: scheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.caseLogFieldNextStep,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: scheme.onSurfaceVariant,
                                ),
                              ),
                              Text(
                                record.nextStep,
                                style: theme.textTheme.bodyMedium,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (onLogNextStep != null) ...[
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: onLogNextStep,
                          icon: const Icon(Icons.playlist_add_check, size: 18),
                          label: Text(l10n.caseLogLogNextStep),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TodoBridgeCard extends StatelessWidget {
  final List<TodoTask> tasks;
  final VoidCallback onCreate;
  final ValueChanged<TodoTask> onToggle;
  final ValueChanged<TodoTask> onOpen;

  const _TodoBridgeCard({
    required this.tasks,
    required this.onCreate,
    required this.onToggle,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final dateFmt = DateFormat.yMMMd(l10n.localeName);

    return Material(
      color: scheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(16),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.task_alt,
                  size: 18,
                  color: AppTheme.accentBlue,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l10n.caseLogTodoSection,
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                FilledButton.tonalIcon(
                  onPressed: onCreate,
                  icon: const Icon(Icons.add_task, size: 16),
                  label: Text(l10n.caseLogTodoAdd),
                ),
              ],
            ),
            if (tasks.isEmpty) ...[
              const SizedBox(height: 6),
              Text(
                l10n.caseLogTodoEmpty,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ] else ...[
              const SizedBox(height: 6),
              for (final task in tasks)
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => onOpen(task),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Checkbox(
                          value: task.completed,
                          onChanged: (_) => onToggle(task),
                          visualDensity: VisualDensity.compact,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                task.title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  decoration: task.completed
                                      ? TextDecoration.lineThrough
                                      : null,
                                  color: task.completed
                                      ? scheme.onSurfaceVariant
                                      : scheme.onSurface,
                                ),
                              ),
                              if (task.due != null)
                                Text(
                                  dateFmt.format(task.due!),
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color:
                                        !task.completed &&
                                            task.isOverdue(DateTime.now())
                                        ? AppTheme.statusRed
                                        : scheme.onSurfaceVariant,
                                  ),
                                ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.open_in_new,
                          size: 16,
                          color: scheme.onSurfaceVariant,
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _CaseFilesCard extends StatelessWidget {
  final List<CaseAttachment> files;
  final ValueChanged<CaseAttachment> onOpen;
  final ValueChanged<CaseAttachment> onDelete;

  const _CaseFilesCard({
    required this.files,
    required this.onOpen,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Material(
      color: scheme.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.caseLogAttachments,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final f in files)
                  InputChip(
                    avatar: Icon(
                      f.isImage
                          ? Icons.image_outlined
                          : Icons.insert_drive_file_outlined,
                      size: 16,
                    ),
                    label: Text(
                      '${f.name} (${FormatHelper.fileSize(f.size)})',
                      overflow: TextOverflow.ellipsis,
                    ),
                    onPressed: () => onOpen(f),
                    onDeleted: () => onDelete(f),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
