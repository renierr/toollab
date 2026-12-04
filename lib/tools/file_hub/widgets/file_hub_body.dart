import 'package:file_selector/file_selector.dart' show XFile;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/widgets/responsive_layout.dart';

import '../file_hub_state.dart';
import 'file_hub_entry_detail.dart';
import 'file_hub_entry_list.dart';

/// List and details side by side when there is room; a single file on a
/// narrow screen goes straight to its details.
class FileHubBody extends StatelessWidget {
  final ValueChanged<List<XFile>> onFiles;

  const FileHubBody({super.key, required this.onFiles});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<FileHubState>();
    final selected = state.selected;

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.canSplit) {
          return Row(
            children: [
              SizedBox(
                width: 320,
                child: FileHubEntryList(
                  onFiles: onFiles,
                  selectedId: selected?.id,
                  openOnTap: false,
                ),
              ),
              const VerticalDivider(width: 1),
              Expanded(
                child: selected == null
                    ? const SizedBox.shrink()
                    : FileHubEntryDetail(
                        key: ValueKey(selected.id),
                        entryId: selected.id,
                      ),
              ),
            ],
          );
        }
        if (state.entries.length == 1 && selected != null) {
          return FileHubEntryDetail(
            key: ValueKey(selected.id),
            entryId: selected.id,
            onFiles: onFiles,
          );
        }
        return FileHubEntryList(onFiles: onFiles, openOnTap: true);
      },
    );
  }
}
