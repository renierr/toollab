import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/tools/case_log/models/case_attachment.dart';

class CaseFilesCard extends StatelessWidget {
  final List<CaseAttachment> files;
  final ValueChanged<CaseAttachment> onOpen;
  final ValueChanged<CaseAttachment> onDelete;

  const CaseFilesCard({
    super.key,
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
