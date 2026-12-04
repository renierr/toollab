import 'package:file_selector/file_selector.dart' show XFile;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/widgets/readable_width.dart';

import '../file_hub_state.dart';
import '../hub_entry.dart';
import 'file_hub_drop_zone.dart';
import 'file_hub_entry_page.dart';
import 'file_hub_file_icon.dart';

class FileHubEntryList extends StatelessWidget {
  final ValueChanged<List<XFile>> onFiles;
  final int? selectedId;

  /// Narrow layout: a tap pushes the entry's page instead of selecting it.
  final bool openOnTap;

  const FileHubEntryList({
    super.key,
    required this.onFiles,
    required this.openOnTap,
    this.selectedId,
  });

  @override
  Widget build(BuildContext context) {
    final entries = context.watch<FileHubState>().entries;
    return ReadableScrollPadding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      builder: (context, padding) => ListView.builder(
        padding: padding,
        itemCount: entries.length + 1,
        itemBuilder: (context, index) {
          if (index == 0) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: FileHubDropZone(onFiles: onFiles, compact: true),
            );
          }
          final entry = entries[entries.length - index];
          return _EntryTile(
            entry: entry,
            selected: entry.id == selectedId,
            openOnTap: openOnTap,
          );
        },
      ),
    );
  }
}

class _EntryTile extends StatelessWidget {
  final HubEntry entry;
  final bool selected;
  final bool openOnTap;

  const _EntryTile({
    required this.entry,
    required this.selected,
    required this.openOnTap,
  });

  @override
  Widget build(BuildContext context) {
    final size = entry.size;
    final parent = entry.parentName;
    return ListTile(
      selected: selected,
      leading: FileHubFileIcon(mime: entry.effectiveMime),
      title: Text(entry.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        [
          if (size != null) FormatHelper.fileSize(size),
          entry.effectiveMime,
          ?parent,
        ].join(' · '),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: entry.busy
          ? const SizedBox.square(
              dimension: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : null,
      onTap: () {
        final state = context.read<FileHubState>();
        state.select(entry);
        if (!openOnTap) return;
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => FileHubEntryPage(entryId: entry.id),
          ),
        );
      },
    );
  }
}
