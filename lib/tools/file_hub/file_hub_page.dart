import 'dart:async';

import 'package:file_selector/file_selector.dart' show XFile;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/shared_file.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/helpers/mime_type_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/widgets/tool_layout.dart';

import 'config.dart';
import 'file_hub_opener.dart';
import 'file_hub_state.dart';
import 'widgets/file_hub_body.dart';
import 'widgets/file_hub_drop_zone.dart';
import 'widgets/file_hub_settings_page.dart';

class FileHubPage extends StatefulWidget {
  final SharedData? sharedData;

  const FileHubPage({super.key, this.sharedData});

  @override
  State<FileHubPage> createState() => _FileHubPageState();
}

class _FileHubPageState extends State<FileHubPage> with DisposeCleanup {
  @override
  void initState() {
    super.initState();
    unawaited(context.read<FileHubState>().loadSettings());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _receive(widget.sharedData);
    });
  }

  @override
  void didUpdateWidget(FileHubPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(widget.sharedData, oldWidget.sharedData)) {
      _receive(widget.sharedData);
    }
  }

  Future<void> _receive(SharedData? data) async {
    if (data == null || data.files.isEmpty) return;
    await _add(data.files);
  }

  Future<void> _add(List<SharedFile> files) async {
    final added = await context.read<FileHubState>().addFiles(files);
    if (!mounted || added.length != 1) return;
    final state = context.read<FileHubState>();
    if (state.defaultFor(added.single) == null || !state.autoOpen) return;
    await FileHubOpener.openDefaultOrDetails(context, added.single);
  }

  void _onPicked(List<XFile> files) {
    unawaited(
      _add([
        for (final f in files)
          f.path.startsWith('content://')
              ? SharedFile(
                  path: '',
                  name: f.name,
                  mimeType: f.mimeType ?? MimeTypeHelper.getMimeType(f.name),
                  contentUri: f.path,
                )
              : SharedFile(
                  path: f.path,
                  name: f.name,
                  mimeType: f.mimeType ?? MimeTypeHelper.getMimeType(f.path),
                ),
      ]),
    );
  }

  void _openSettings() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const FileHubSettingsPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isEmpty = context.select<FileHubState, bool>((s) => s.isEmpty);

    return ToolLayout(
      title: FileHubTool.config.localizedName(l10n),
      actions: [
        if (!isEmpty)
          IconButton(
            tooltip: l10n.fileHubClearAll,
            icon: const Icon(Icons.clear_all),
            onPressed: () => context.read<FileHubState>().release(),
          ),
        IconButton(
          tooltip: l10n.fileHubSettings,
          icon: const Icon(Icons.settings_outlined),
          onPressed: _openSettings,
        ),
      ],
      child: isEmpty
          ? Padding(
              padding: const EdgeInsets.all(16),
              child: FileHubDropZone(onFiles: _onPicked),
            )
          : FileHubBody(onFiles: _onPicked),
    );
  }
}
