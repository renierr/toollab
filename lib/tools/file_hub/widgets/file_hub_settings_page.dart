import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_registry.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/widgets/readable_width.dart';
import 'package:tool_lab/widgets/settings_section_label.dart';

import '../file_hub_state.dart';
import '../hub_handlers.dart';
import 'file_hub_file_icon.dart';

class FileHubSettingsPage extends StatelessWidget {
  const FileHubSettingsPage({super.key});

  /// Resolves a stored handler id without an entry to match against.
  static String _handlerLabel(AppLocalizations l10n, String id) {
    final (kind, value) = switch (id.split(':')) {
      [final k, final v] => (k, v),
      _ => ('', id),
    };
    if (kind == 'viewer') {
      final viewer = HubViewerKind.values
          .where((v) => v.name == value)
          .firstOrNull;
      return viewer?.label(l10n) ?? id;
    }
    final tool = ToolRegistry.all.where((t) => t.id == value).firstOrNull;
    return tool?.localizedName(l10n) ?? id;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = context.watch<FileHubState>();
    final defaults = state.defaults.entries.toList()
      ..sort((a, b) => a.key.compareTo(b.key));

    return Scaffold(
      appBar: AppBar(title: Text(l10n.fileHubSettings)),
      body: SafeArea(
        child: ReadableScrollPadding(
          maxWidth: 720,
          builder: (context, padding) => ListView(
            padding: padding,
            children: [
              SettingsSectionLabel(title: l10n.fileHubSettingsOpening),
              SwitchListTile(
                title: Text(l10n.fileHubSettingsAutoOpen),
                subtitle: Text(l10n.fileHubSettingsAutoOpenHint),
                value: state.autoOpen,
                onChanged: state.setAutoOpen,
              ),
              SwitchListTile(
                title: Text(l10n.fileHubSettingsRemoteImages),
                subtitle: Text(l10n.fileHubSettingsRemoteImagesHint),
                value: state.remoteImages,
                onChanged: state.setRemoteImages,
              ),
              SettingsSectionLabel(
                title: l10n.fileHubSettingsDefaults,
                description: l10n.fileHubSettingsDefaultsHint,
              ),
              if (defaults.isEmpty)
                ListTile(title: Text(l10n.fileHubSettingsNoDefaults)),
              for (final MapEntry(key: mime, value: handler) in defaults)
                ListTile(
                  leading: FileHubFileIcon(mime: mime),
                  title: Text(mime),
                  subtitle: Text(_handlerLabel(l10n, handler)),
                  trailing: IconButton(
                    tooltip: l10n.fileHubClearDefault,
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => state.setDefault(mime, null),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
