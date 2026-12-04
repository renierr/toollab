import 'package:file_selector/file_selector.dart' show XFile;
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/widgets/file_drop_zone.dart';

import '../config.dart';

class FileHubDropZone extends StatelessWidget {
  final ValueChanged<List<XFile>> onFiles;
  final bool compact;

  const FileHubDropZone({
    super.key,
    required this.onFiles,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return FileDropZone(
      onFilesSelected: onFiles,
      multiple: true,
      androidContentUris: true,
      compact: compact,
      allowedExtensions: const [],
      typeLabel: l10n.fileHubTypeLabel,
      accentColor: FileHubTool.config.accentColor,
      title: l10n.fileHubDropTitle,
      subtitle: l10n.fileHubDropSubtitle,
      icon: FileHubTool.config.icon,
    );
  }
}
