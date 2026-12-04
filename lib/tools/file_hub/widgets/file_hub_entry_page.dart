import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../file_hub_state.dart';
import 'file_hub_entry_detail.dart';

class FileHubEntryPage extends StatelessWidget {
  final int entryId;

  const FileHubEntryPage({super.key, required this.entryId});

  @override
  Widget build(BuildContext context) {
    final name = context.select<FileHubState, String>(
      (s) => s.byId(entryId)?.name ?? '',
    );
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: SafeArea(
        child: FileHubEntryDetail(entryId: entryId, popOnRemove: true),
      ),
    );
  }
}
