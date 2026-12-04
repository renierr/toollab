import 'dart:async';

import 'package:file_selector/file_selector.dart' show XFile;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/helpers/file_save_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/widgets/readable_width.dart';

import '../file_hub_opener.dart';
import '../file_hub_state.dart';
import '../hub_entry.dart';
import '../hub_handlers.dart';
import 'file_hub_drop_zone.dart';
import 'file_hub_info_card.dart';

class FileHubEntryDetail extends StatelessWidget {
  final int entryId;

  /// Shown as a compact drop zone below, when the list itself is hidden.
  final ValueChanged<List<XFile>>? onFiles;

  /// Set on a pushed entry page, which has nothing left to show after removal.
  final bool popOnRemove;

  const FileHubEntryDetail({
    super.key,
    required this.entryId,
    this.onFiles,
    this.popOnRemove = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final state = context.watch<FileHubState>();
    final entry = state.byId(entryId);
    if (entry == null) return const SizedBox.shrink();
    final handlers = entry.probed
        ? HubHandlers.forEntry(entry)
        : const <HubHandler>[];
    final defaultId = state.defaultFor(entry);
    final onFiles = this.onFiles;

    return ReadableScrollPadding(
      padding: const EdgeInsets.all(12),
      builder: (context, padding) => ListView(
        padding: padding,
        children: [
          FileHubInfoCard(entry: entry),
          if (entry.busy) const LinearProgressIndicator(),
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 16, 4, 4),
            child: Text(
              l10n.fileHubOpenWith,
              style: theme.textTheme.titleSmall,
            ),
          ),
          if (!entry.probed)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: CircularProgressIndicator()),
            ),
          for (final handler in handlers)
            _HandlerTile(
              entry: entry,
              handler: handler,
              isDefault: handler.id == defaultId,
            ),
          const SizedBox(height: 12),
          _EntryActions(entry: entry, popOnRemove: popOnRemove),
          if (onFiles != null) ...[
            const SizedBox(height: 16),
            FileHubDropZone(onFiles: onFiles, compact: true),
          ],
        ],
      ),
    );
  }
}

class _HandlerTile extends StatelessWidget {
  final HubEntry entry;
  final HubHandler handler;
  final bool isDefault;

  const _HandlerTile({
    required this.entry,
    required this.handler,
    required this.isDefault,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final mime = entry.effectiveMime;
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: ListTile(
        leading: Icon(handler.icon),
        title: Text(handler.label(l10n)),
        subtitle: switch (handler) {
          HubViewerHandler() => Text(l10n.fileHubBuiltInViewer),
          HubToolHandler() => null,
        },
        trailing: IconButton(
          tooltip: isDefault
              ? l10n.fileHubClearDefault
              : l10n.fileHubSetDefault(mime),
          icon: Icon(
            isDefault ? Icons.star : Icons.star_border,
            color: isDefault ? AppTheme.accentAmber : null,
          ),
          onPressed: () => context.read<FileHubState>().setDefault(
            mime,
            isDefault ? null : handler.id,
          ),
        ),
        onTap: entry.busy
            ? null
            : () => FileHubOpener.open(context, entry, handler),
      ),
    );
  }
}

class _EntryActions extends StatelessWidget {
  final HubEntry entry;
  final bool popOnRemove;

  const _EntryActions({required this.entry, required this.popOnRemove});

  // Sharing needs a real file the share sheet can hand on.
  Future<void> _share(BuildContext context) async {
    final path = await context.read<FileHubState>().localPath(entry);
    if (path != null) await FileSaveHelper.shareFile(path, entry.effectiveMime);
  }

  // A content URI is passed on as is; the other app reads the original.
  Future<void> _openExternally(BuildContext context) async {
    final path =
        entry.localPath ??
        entry.source.contentUri ??
        await context.read<FileHubState>().localPath(entry);
    if (path != null) await FileSaveHelper.openFile(path, entry.effectiveMime);
  }

  Future<void> _save(BuildContext context) async {
    final path = await context.read<FileHubState>().readablePath(entry);
    if (path == null || !context.mounted) return;
    await FileSaveHelper.saveFileFromPath(
      context: context,
      suggestedName: entry.name,
      sourcePath: path,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final enabled = !entry.busy;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        OutlinedButton.icon(
          onPressed: enabled ? () => unawaited(_share(context)) : null,
          icon: const Icon(Icons.share_outlined),
          label: Text(l10n.fileHubShare),
        ),
        OutlinedButton.icon(
          onPressed: enabled ? () => unawaited(_openExternally(context)) : null,
          icon: const Icon(Icons.open_in_new),
          label: Text(l10n.fileHubOpenExternally),
        ),
        OutlinedButton.icon(
          onPressed: enabled ? () => unawaited(_save(context)) : null,
          icon: const Icon(Icons.save_alt),
          label: Text(l10n.fileHubSaveCopy),
        ),
        OutlinedButton.icon(
          onPressed: () {
            unawaited(context.read<FileHubState>().remove(entry));
            if (popOnRemove) Navigator.of(context).maybePop();
          },
          icon: const Icon(Icons.remove_circle_outline),
          label: Text(l10n.fileHubRemove),
        ),
      ],
    );
  }
}
