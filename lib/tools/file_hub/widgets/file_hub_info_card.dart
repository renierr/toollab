import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/helpers/clipboard_helper.dart';
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/widgets/data_row.dart';
import 'package:tool_lab/widgets/info_card.dart';

import '../file_hub_state.dart';
import '../hub_entry.dart';
import 'file_hub_file_icon.dart';

class FileHubInfoCard extends StatelessWidget {
  final HubEntry entry;

  const FileHubInfoCard({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final size = entry.size;
    final sniffed = entry.sniffedMime;
    final parent = entry.parentName;
    final hash = entry.sha256;

    return InfoCard(
      icon: FileHubFileIcon.iconFor(entry.effectiveMime),
      title: entry.name,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 6,
        children: [
          InfoRow(
            label: l10n.fileHubSize,
            value: size == null ? '' : FormatHelper.fileSize(size),
          ),
          InfoRow(label: l10n.fileHubDeclaredType, value: entry.declaredMime),
          if (sniffed != null)
            InfoRow(label: l10n.fileHubDetectedType, value: sniffed),
          if (parent != null) InfoRow(label: l10n.fileHubFrom, value: parent),
          InfoRow(
            label: l10n.fileHubSource,
            value: entry.localPath == null
                ? l10n.fileHubSourceStream
                : l10n.fileHubSourceLocal,
          ),
          if (entry.mimeMismatch)
            Row(
              spacing: 8,
              children: [
                const Icon(
                  Icons.warning_amber,
                  color: AppTheme.statusAmber,
                  size: 18,
                ),
                Expanded(
                  child: Text(
                    l10n.fileHubMimeMismatch(sniffed ?? ''),
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          if (hash == null)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: entry.busy
                    ? null
                    : () => context.read<FileHubState>().computeHash(entry),
                icon: const Icon(Icons.fingerprint),
                label: Text(l10n.fileHubComputeHash),
              ),
            )
          else
            Row(
              children: [
                Expanded(
                  child: SelectableText(
                    'SHA-256  $hash',
                    style: theme.textTheme.bodySmall?.copyWith(
                      fontFamily: 'monospace',
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.fileHubCopy,
                  icon: const Icon(Icons.copy, size: 18),
                  onPressed: () => ClipboardHelper.setText(hash),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
