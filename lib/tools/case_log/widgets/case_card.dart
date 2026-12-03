import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/tools/case_log/case_log_colors.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
import 'package:tool_lab/tools/case_log/widgets/case_status_chip.dart';

class CaseCard extends StatelessWidget {
  final CaseRecord record;
  final int entryCount;
  final int? lastActivityAt;
  final bool selected;
  final VoidCallback onTap;

  const CaseCard({
    super.key,
    required this.record,
    required this.entryCount,
    this.lastActivityAt,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final now = DateTime.now();
    final overdue = record.isOverdue(now);
    final statusColor = CaseLogColors.forStatus(record.status);
    final dateFmt = DateFormat.yMMMd(l10n.localeName);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Material(
        color: selected
            ? scheme.secondaryContainer
            : overdue
            ? Color.alphaBlend(
                AppTheme.statusRed.withValues(alpha: 0.1),
                scheme.surfaceContainerHigh,
              )
            : scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: overdue ? AppTheme.statusRed : statusColor,
                  width: 4,
                ),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        record.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: record.isClosed
                              ? scheme.onSurfaceVariant
                              : scheme.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    CaseStatusBadge(status: record.status, compact: true),
                  ],
                ),
                if (record.counterparty.isNotEmpty ||
                    record.reference.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    [
                      if (record.counterparty.isNotEmpty) record.counterparty,
                      if (record.reference.isNotEmpty) record.reference,
                    ].join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
                if (record.summary.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(
                    record.summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurface.withValues(alpha: 0.85),
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Wrap(
                  spacing: 10,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (record.deadline != null)
                      _MetaChip(
                        icon: Icons.event_outlined,
                        label: overdue
                            ? l10n.caseLogDeadlineOverdue(
                                dateFmt.format(record.deadline!),
                              )
                            : l10n.caseLogDeadlineDue(
                                dateFmt.format(record.deadline!),
                              ),
                        color: overdue
                            ? AppTheme.statusRed
                            : scheme.onSurfaceVariant,
                      ),
                    _MetaChip(
                      icon: Icons.history,
                      label: l10n.caseLogEntryCount(entryCount),
                      color: scheme.onSurfaceVariant,
                    ),
                    if (record.linkedTodoId != null)
                      _MetaChip(
                        icon: Icons.task_alt,
                        label: l10n.toolNameTodo,
                        color: AppTheme.accentBlue,
                      ),
                    if (lastActivityAt != null)
                      _MetaChip(
                        icon: Icons.schedule,
                        label: dateFmt.format(
                          DateTime.fromMillisecondsSinceEpoch(lastActivityAt!),
                        ),
                        color: scheme.onSurfaceVariant,
                      ),
                    for (final tag in record.tags.take(3))
                      _MetaChip(
                        icon: Icons.tag,
                        label: tag,
                        color: scheme.primary,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _MetaChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: color),
        const SizedBox(width: 3),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color),
        ),
      ],
    );
  }
}
