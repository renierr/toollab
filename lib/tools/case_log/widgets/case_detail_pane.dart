import 'dart:async';
import 'dart:convert';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/helpers/file_save_helper.dart';
import 'package:tool_lab/helpers/temp_file_manager.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/tools/case_log/case_log_export.dart';
import 'package:tool_lab/tools/case_log/case_log_state.dart';
import 'package:tool_lab/tools/case_log/models/case_attachment.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
import 'package:tool_lab/tools/case_log/widgets/case_detail_header.dart';
import 'package:tool_lab/tools/case_log/widgets/case_edit_page.dart';
import 'package:tool_lab/tools/case_log/widgets/case_entry_edit_page.dart';
import 'package:tool_lab/tools/case_log/widgets/case_files_card.dart';
import 'package:tool_lab/tools/case_log/widgets/case_import_page.dart';
import 'package:tool_lab/tools/case_log/widgets/case_overview_card.dart';
import 'package:tool_lab/tools/case_log/widgets/case_timeline_tile.dart';
import 'package:tool_lab/tools/case_log/widgets/case_todo_bridge_card.dart';
import 'package:tool_lab/tools/todo/config.dart';
import 'package:tool_lab/tools/todo/models/todo_task.dart';
import 'package:tool_lab/tools/todo/todo_state.dart';
import 'package:tool_lab/widgets/confirm_action_dialog.dart';
import 'package:tool_lab/widgets/readable_width.dart';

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
    final caseState = context.read<CaseLogState>();
    final todoState = context.read<TodoState>();
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);

    await caseState.updateCase(
      record.copyWith(
        title: result.title,
        contacts: result.contacts,
        reference: result.reference,
        status: result.status,
        summary: result.summary,
        nextStep: result.nextStep,
        deadlineAt: () => result.deadlineAt,
        tags: result.tags,
      ),
    );

    if (result.deadlineAt != record.deadlineAt) {
      if (!todoState.loaded) await todoState.load();
      final openLinked = todoState
          .tasksForCase(record.shortId, legacyLinkedId: record.linkedTodoId)
          .where((t) => !t.completed)
          .toList();
      if (openLinked.isNotEmpty) {
        for (final task in openLinked) {
          await todoState.syncFollowUpDeadline(task.shortId, result.deadlineAt);
        }
        if (mounted) {
          messenger.showSnackBar(
            SnackBar(content: Text(l10n.caseLogTodoSyncedSnack)),
          );
        }
      }
    }
  }

  Future<void> _syncTodoDeadlines(
    CaseRecord record,
    List<TodoTask> tasks,
  ) async {
    final todoState = context.read<TodoState>();
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    for (final task in tasks) {
      if (!task.completed && task.dueAt != record.deadlineAt) {
        await todoState.syncFollowUpDeadline(task.shortId, record.deadlineAt);
      }
    }
    if (!mounted) return;
    messenger.showSnackBar(
      SnackBar(content: Text(l10n.caseLogTodoSyncedSnack)),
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
    if (!todoState.loaded) await todoState.load();
    if (!mounted) return;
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

  Future<void> _deleteAttachment(CaseAttachment attachment) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await ConfirmActionDialog.show(
      context: context,
      title: l10n.commonDelete,
      message: l10n.caseLogDeleteAttachmentConfirm(attachment.name),
      cancelLabel: l10n.commonCancel,
      confirmLabel: l10n.commonDelete,
    );
    if (confirmed != true || !mounted) return;
    await context.read<CaseLogState>().deleteAttachment(attachment);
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
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.caseLogExportFailed('$e'))));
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
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.caseLogExportFailed('$e'))));
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _copyAiContext(CaseRecord record) async {
    final l10n = AppLocalizations.of(context);
    final state = context.read<CaseLogState>();
    final text = CaseLogExport.buildAiContext(
      record: record,
      entries: state.entriesFor(record.shortId, newestFirst: false),
      attachments: state.attachmentsForCase(record.shortId),
      l10n: l10n,
    );
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(l10n.caseLogAiContextCopied)));
  }

  Future<void> _saveAiContext(CaseRecord record) async {
    if (_exporting) return;
    final l10n = AppLocalizations.of(context);
    final state = context.read<CaseLogState>();
    setState(() => _exporting = true);
    try {
      final md = CaseLogExport.buildAiContext(
        record: record,
        entries: state.entriesFor(record.shortId, newestFirst: false),
        attachments: state.attachmentsForCase(record.shortId),
        l10n: l10n,
      );
      if (!mounted) return;
      final name =
          '${CaseLogExport.sanitizeFileName(record.title)}_ai_context.md';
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
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l10n.caseLogExportFailed('$e'))));
      }
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _appendMarkdown(CaseRecord record) async {
    final updated = await CaseImportPage.push(context, targetCase: record);
    if (updated == null || !mounted) return;
    if (updated.deadlineAt != record.deadlineAt) {
      final todoState = context.read<TodoState>();
      if (!todoState.loaded) await todoState.load();
      final openLinked = todoState
          .tasksForCase(record.shortId, legacyLinkedId: record.linkedTodoId)
          .where((t) => !t.completed)
          .toList();
      for (final task in openLinked) {
        await todoState.syncFollowUpDeadline(task.shortId, updated.deadlineAt);
      }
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
    if (!mounted) return;
    final refreshed = context.read<TodoState>();
    if (!refreshed.loaded) unawaited(refreshed.load());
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
    final hasOutOfSyncDeadline =
        record.deadlineAt != null &&
        linkedTasks.any((t) => !t.completed && t.dueAt != record.deadlineAt);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ReadableScrollPadding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 96),
      builder: (context, padding) => CustomScrollView(
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              padding.left,
              padding.top,
              padding.right,
              12,
            ),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CaseDetailHeader(
                    record: record,
                    exporting: _exporting,
                    onEdit: () => _editCase(record),
                    onDelete: () => _deleteCase(record),
                    onExportPdf: () => _exportPdf(record),
                    onExportMarkdown: () => _exportMarkdown(record),
                    onCopyAiContext: () => _copyAiContext(record),
                    onSaveAiContext: () => _saveAiContext(record),
                    onAppendMarkdown: () => _appendMarkdown(record),
                  ),
                  const SizedBox(height: 10),
                  CaseStatusStrip(
                    current: record.status,
                    onChanged: (s) => state.setStatus(record, s),
                  ),
                  const SizedBox(height: 12),
                  CaseOverviewCard(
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
                  CaseTodoBridgeCard(
                    tasks: linkedTasks,
                    onCreate: () => _createTodoFollowUp(record),
                    onSyncDeadline: hasOutOfSyncDeadline
                        ? () => _syncTodoDeadlines(record, linkedTasks)
                        : null,
                    onToggle: todoState.toggleCompleted,
                    onOpen: _openLinkedTodo,
                  ),
                  if (caseFiles.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    CaseFilesCard(
                      files: caseFiles,
                      onOpen: _openAttachment,
                      onDelete: _deleteAttachment,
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
                ],
              ),
            ),
          ),
          if (entries.isEmpty)
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                padding.left,
                0,
                padding.right,
                padding.bottom,
              ),
              sliver: SliverToBoxAdapter(
                child: Material(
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
                ),
              ),
            )
          else
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                padding.left,
                0,
                padding.right,
                padding.bottom,
              ),
              sliver: SliverList.builder(
                itemCount: entries.length,
                itemBuilder: (context, i) {
                  final entry = entries[i];
                  return CaseTimelineTile(
                    entry: entry,
                    attachments: state.attachmentsForEntry(
                      record.shortId,
                      entry.shortId,
                    ),
                    isFirst: i == 0,
                    isLast: i == entries.length - 1,
                    onEdit: () => _editEntry(record, entry),
                    onDelete: () => _deleteEntry(entry),
                    onBodyUpdated: (md) =>
                        state.updateEntry(entry.copyWith(body: md)),
                    onOpenAttachment: _openAttachment,
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
