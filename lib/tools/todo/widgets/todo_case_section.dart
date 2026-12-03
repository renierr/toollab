import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/providers/app_state.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/tools/case_log/case_log_state.dart';
import 'package:tool_lab/tools/case_log/config.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
import 'package:tool_lab/tools/case_log/widgets/case_status_chip.dart';
import 'package:tool_lab/tools/todo/models/todo_task.dart';
import 'package:tool_lab/tools/todo/todo_state.dart';

class TodoCaseSection extends StatefulWidget {
  final TodoTask task;

  const TodoCaseSection({super.key, required this.task});

  @override
  State<TodoCaseSection> createState() => _TodoCaseSectionState();
}

class _TodoCaseSectionState extends State<TodoCaseSection> {
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    if (widget.task.caseId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final caseState = context.read<CaseLogState>();
        if (!caseState.loaded) caseState.load();
      });
    }
  }

  @override
  void didUpdateWidget(covariant TodoCaseSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.task.caseId != null &&
        widget.task.caseId != oldWidget.task.caseId) {
      final caseState = context.read<CaseLogState>();
      if (!caseState.loaded) caseState.load();
    }
  }

  Future<void> _convertToCase() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      final l10n = AppLocalizations.of(context);
      final appState = context.read<AppState>();
      final todoState = context.read<TodoState>();
      final caseState = context.read<CaseLogState>();
      caseState.attachSyncHost(appState);

      final created = await caseState.createCase(
        title: widget.task.title,
        summary: widget.task.note,
        deadlineAt: widget.task.dueAt,
        linkedTodoId: widget.task.shortId,
        tags: widget.task.tags,
      );

      final todoAtts = todoState.attachmentsFor(widget.task.shortId);
      for (final att in todoAtts) {
        final bytes = await todoState.attachmentData(att);
        if (bytes != null) {
          await caseState.addAttachment(
            caseId: created.shortId,
            name: att.name,
            mimeType: att.mimeType,
            data: bytes,
          );
        }
      }

      await todoState.setCaseId(widget.task, created.shortId);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.todoCaseConvertedSnack)));
      caseState.selectCase(created.shortId);
      await context.push(CaseLogTool.config.route);
      if (mounted) {
        final refreshed = context.read<CaseLogState>();
        if (!refreshed.loaded) unawaited(refreshed.load());
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openCase(String caseId) async {
    final caseState = context.read<CaseLogState>();
    caseState.selectCase(caseId);
    await context.push(CaseLogTool.config.route);
    if (!mounted) return;
    final refreshed = context.read<CaseLogState>();
    if (!refreshed.loaded) unawaited(refreshed.load());
  }

  Future<void> _unlink(CaseRecord? linkedCase) async {
    final todoState = context.read<TodoState>();
    final caseState = context.read<CaseLogState>();
    await todoState.setCaseId(widget.task, null);
    if (linkedCase != null && linkedCase.linkedTodoId == widget.task.shortId) {
      await caseState.setLinkedTodoId(linkedCase, null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final caseId = widget.task.caseId;

    if (caseId == null) {
      return ListTile(
        leading: const Icon(
          Icons.topic_outlined,
          color: AppTheme.accentAmberLight,
        ),
        title: Text(l10n.todoCaseConvert),
        subtitle: Text(
          l10n.todoCaseConvertSubtitle,
          style: theme.textTheme.bodySmall?.copyWith(
            color: scheme.onSurfaceVariant,
          ),
        ),
        trailing: _busy
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(strokeWidth: 2),
              )
            : const Icon(Icons.chevron_right),
        onTap: _busy ? null : _convertToCase,
      );
    }

    final linked = context.select<CaseLogState, CaseRecord?>(
      (s) => s.caseById(caseId),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.topic_outlined,
                size: 18,
                color: AppTheme.accentAmberLight,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  linked?.title ?? l10n.todoCaseSectionTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (linked != null) ...[
                const SizedBox(width: 8),
                CaseStatusBadge(status: linked.status, compact: true),
              ],
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              FilledButton.tonalIcon(
                onPressed: () => _openCase(caseId),
                icon: const Icon(Icons.open_in_new, size: 16),
                label: Text(l10n.todoCaseOpen),
              ),
              TextButton(
                onPressed: () => _unlink(linked),
                child: Text(l10n.todoCaseUnlink),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
