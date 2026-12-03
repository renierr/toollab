import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/tools/case_log/case_log_colors.dart';
import 'package:tool_lab/tools/case_log/case_log_export.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
import 'package:tool_lab/tools/case_log/widgets/case_status_chip.dart';

class CaseDetailHeader extends StatelessWidget {
  final CaseRecord record;
  final bool exporting;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onExportPdf;
  final VoidCallback onExportMarkdown;
  final VoidCallback onCopyAiContext;
  final VoidCallback onSaveAiContext;
  final VoidCallback onAppendMarkdown;

  const CaseDetailHeader({
    super.key,
    required this.record,
    required this.exporting,
    required this.onEdit,
    required this.onDelete,
    required this.onExportPdf,
    required this.onExportMarkdown,
    required this.onCopyAiContext,
    required this.onSaveAiContext,
    required this.onAppendMarkdown,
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
                  switch (v) {
                    case 'pdf':
                      onExportPdf();
                    case 'md':
                      onExportMarkdown();
                    case 'ai_copy':
                      onCopyAiContext();
                    case 'ai_file':
                      onSaveAiContext();
                    case 'append':
                      onAppendMarkdown();
                  }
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
                  const PopupMenuDivider(),
                  PopupMenuItem(
                    value: 'ai_copy',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.auto_awesome_outlined),
                      title: Text(l10n.caseLogAiContextCopy),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'ai_file',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.attach_file_outlined),
                      title: Text(l10n.caseLogAiContextSaveFile),
                    ),
                  ),
                  PopupMenuItem(
                    value: 'append',
                    child: ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.playlist_add_outlined),
                      title: Text(l10n.caseLogAppendMenu),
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
        if (record.contacts.isNotEmpty || record.tags.isNotEmpty) ...[
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final contact in record.contacts)
                _InfoPill(
                  icon: Icons.person_outline,
                  label: contact,
                  color: scheme.onSurface,
                ),
              for (final tag in record.tags)
                _InfoPill(icon: Icons.tag, label: tag, color: scheme.primary),
            ],
          ),
        ],
      ],
    );
  }
}

class _InfoPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _InfoPill({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: scheme.onSurfaceVariant),
          const SizedBox(width: 4),
          Text(
            label,
            style: theme.textTheme.labelSmall?.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class CaseStatusStrip extends StatelessWidget {
  final CaseStatus current;
  final ValueChanged<CaseStatus> onChanged;

  const CaseStatusStrip({
    super.key,
    required this.current,
    required this.onChanged,
  });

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
