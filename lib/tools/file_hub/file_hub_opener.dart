import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/shared_file.dart';
import 'package:tool_lab/l10n/app_localizations.dart';

import 'file_hub_state.dart';
import 'hub_entry.dart';
import 'hub_handlers.dart';
import 'widgets/file_hub_entry_page.dart';
import 'widgets/file_hub_viewer_page.dart';

/// Hands an entry to a viewer or tool, full screen above the hub.
class FileHubOpener {
  FileHubOpener._();

  static Future<void> open(
    BuildContext context,
    HubEntry entry,
    HubHandler handler,
  ) async {
    final state = context.read<FileHubState>();
    final router = GoRouter.of(context);
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);

    switch (handler) {
      case HubToolHandler(:final tool):
        final SharedFile file;
        if (tool.acceptsContentUris) {
          file = entry.toSharedFile(streamable: true);
        } else {
          final path = tool.readsDescriptorPaths
              ? await state.readablePath(entry)
              : await state.localPath(entry);
          if (path == null) {
            messenger.showSnackBar(
              SnackBar(content: Text(l10n.fileHubCopyFailed(entry.name))),
            );
            return;
          }
          file = entry.withPath(path);
        }
        await router.push(tool.route, extra: SharedData.single(file));
      case HubViewerHandler(:final kind):
        final path = await state.readablePath(entry);
        if (path == null) {
          messenger.showSnackBar(
            SnackBar(content: Text(l10n.fileHubCopyFailed(entry.name))),
          );
          return;
        }
        await navigator.push(
          MaterialPageRoute<void>(
            builder: (_) =>
                FileHubViewerPage(entryId: entry.id, kind: kind, path: path),
          ),
        );
    }
  }

  /// Opens the remembered handler, or the entry's own page to pick one.
  static Future<void> openDefaultOrDetails(
    BuildContext context,
    HubEntry entry,
  ) async {
    final state = context.read<FileHubState>();
    await state.loadSettings();
    if (!context.mounted) return;
    final handler = state.autoOpen
        ? HubHandlers.byId(entry, state.defaultFor(entry))
        : null;
    if (handler != null) {
      await open(context, entry, handler);
      return;
    }
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => FileHubEntryPage(entryId: entry.id),
      ),
    );
  }
}
