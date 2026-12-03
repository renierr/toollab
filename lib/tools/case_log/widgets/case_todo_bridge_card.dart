import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/tools/todo/models/todo_task.dart';

class CaseTodoBridgeCard extends StatelessWidget {
  final List<TodoTask> tasks;
  final VoidCallback onCreate;
  final VoidCallback? onSyncDeadline;
  final ValueChanged<TodoTask> onToggle;
  final ValueChanged<TodoTask> onOpen;

  const CaseTodoBridgeCard({
    super.key,
    required this.tasks,
    required this.onCreate,
    this.onSyncDeadline,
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
            Wrap(
              spacing: 8,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.task_alt,
                      size: 18,
                      color: AppTheme.accentBlue,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      l10n.caseLogTodoSection,
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    if (onSyncDeadline != null)
                      IconButton(
                        onPressed: onSyncDeadline,
                        icon: const Icon(Icons.event_repeat, size: 18),
                        tooltip: l10n.caseLogTodoSyncDeadline,
                        visualDensity: VisualDensity.compact,
                      ),
                    FilledButton.tonalIcon(
                      onPressed: onCreate,
                      icon: const Icon(Icons.add_task, size: 16),
                      label: Text(l10n.caseLogTodoAdd),
                    ),
                  ],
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
