import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/helpers/debug_log.dart';
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/helpers/mime_type_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/widgets/readable_width.dart';
import 'package:tool_lab/widgets/responsive_alert_dialog.dart';

import '../../file_hub_opener.dart';
import '../../file_hub_state.dart';
import '../../formats/archive_reader.dart';
import '../file_hub_file_icon.dart';
import 'hub_viewer_message.dart';

class HubArchiveViewer extends StatefulWidget {
  final String path;
  final String name;
  final String mimeType;

  const HubArchiveViewer({
    super.key,
    required this.path,
    required this.name,
    required this.mimeType,
  });

  @override
  State<HubArchiveViewer> createState() => _HubArchiveViewerState();
}

class _HubArchiveViewerState extends State<HubArchiveViewer> {
  ArchiveListing? _listing;
  Object? _error;
  String? _password;
  String _filter = '';
  bool _extracting = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    final kind = ArchiveReader.kindFor(widget.name, widget.mimeType);
    if (kind == null) return;
    final state = context.read<FileHubState>();
    setState(() => _error = null);
    try {
      final workDir = await state.reserveWorkDir();
      final listing = await ArchiveReader.list(
        path: widget.path,
        name: widget.name,
        kind: kind,
        workDir: workDir,
        password: _password,
      );
      if (listing.containerPath != widget.path) {
        await state.trackTemp(listing.containerPath);
      }
      final single = listing.singleFilePath;
      if (single != null) await state.trackTemp(single);
      if (mounted) setState(() => _listing = listing);
    } on ArchivePasswordRequired {
      if (!mounted) return;
      final password = await showDialog<String>(
        context: context,
        builder: (_) => const _PasswordDialog(),
      );
      if (password == null || !mounted) {
        if (mounted) setState(() => _error = const ArchivePasswordRequired());
        return;
      }
      _password = password;
      await _load();
    } catch (e) {
      errorLog('[FileHub] Failed to list ${widget.name}: $e');
      if (mounted) setState(() => _error = e);
    }
  }

  Future<void> _openEntry(ArchiveEntryInfo entry) async {
    final listing = _listing;
    if (listing == null || _extracting) return;
    final state = context.read<FileHubState>();
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context);
    setState(() => _extracting = true);
    try {
      final target = await state.reservePath(entry.baseName);
      await ArchiveReader.extract(
        path: listing.containerPath,
        kind: listing.kind,
        entryName: entry.name,
        targetPath: target,
        password: _password,
      );
      final added = await state.addLocalFile(
        target,
        entry.baseName,
        parentName: widget.name,
      );
      if (!mounted) return;
      await FileHubOpener.openDefaultOrDetails(context, added);
    } catch (e) {
      errorLog('[FileHub] Failed to extract ${entry.name}: $e');
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.fileHubExtractFailed(entry.baseName))),
      );
    } finally {
      if (mounted) setState(() => _extracting = false);
    }
  }

  Future<void> _openSingle(String path) async {
    final state = context.read<FileHubState>();
    final name = path.split(RegExp(r'[\\/]')).last;
    final added = await state.addLocalFile(path, name, parentName: widget.name);
    if (!mounted) return;
    await FileHubOpener.openDefaultOrDetails(context, added);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final listing = _listing;
    final error = _error;
    if (error != null) {
      return HubViewerMessage(
        icon: Icons.lock_outline,
        message: error is ArchivePasswordRequired
            ? l10n.fileHubArchivePassword
            : l10n.fileHubParseFailed('$error'),
      );
    }
    if (listing == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final single = listing.singleFilePath;
    if (single != null) {
      return ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.unarchive_outlined),
            title: Text(single.split(RegExp(r'[\\/]')).last),
            subtitle: Text(l10n.fileHubDecompressed),
            onTap: () => _openSingle(single),
          ),
        ],
      );
    }

    final files = listing.entries
        .where((e) => !e.isDirectory)
        .where(
          (e) =>
              _filter.isEmpty ||
              e.name.toLowerCase().contains(_filter.toLowerCase()),
        )
        .toList();
    final total = listing.entries.where((e) => !e.isDirectory).length;

    return Column(
      children: [
        if (_extracting) const LinearProgressIndicator(),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Row(
            children: [
              Expanded(child: Text(l10n.fileHubArchiveCount(total))),
              if (total > 12)
                SizedBox(
                  width: 200,
                  child: TextField(
                    decoration: InputDecoration(
                      isDense: true,
                      prefixIcon: const Icon(Icons.search),
                      hintText: l10n.fileHubFilter,
                    ),
                    onChanged: (v) => setState(() => _filter = v),
                  ),
                ),
            ],
          ),
        ),
        Expanded(
          child: ReadableScrollPadding(
            builder: (context, padding) => ListView.builder(
              padding: padding,
              itemCount: files.length,
              itemBuilder: (context, i) => _ArchiveEntryTile(
                entry: files[i],
                onTap: () => _openEntry(files[i]),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ArchiveEntryTile extends StatelessWidget {
  final ArchiveEntryInfo entry;
  final VoidCallback onTap;

  const _ArchiveEntryTile({required this.entry, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final dir = entry.name.length > entry.baseName.length
        ? entry.name.substring(0, entry.name.length - entry.baseName.length)
        : '';
    final modified = entry.modified;
    return ListTile(
      dense: true,
      leading: FileHubFileIcon(
        mime: MimeTypeHelper.getMimeType(entry.baseName),
      ),
      title: Text(entry.baseName, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        [
          FormatHelper.fileSize(entry.size),
          if (modified != null) FormatHelper.dateTime(modified),
          if (dir.isNotEmpty) dir,
        ].join(' · '),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: onTap,
    );
  }
}

class _PasswordDialog extends StatefulWidget {
  const _PasswordDialog();

  @override
  State<_PasswordDialog> createState() => _PasswordDialogState();
}

class _PasswordDialogState extends State<_PasswordDialog> with DisposeCleanup {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    onDispose(_controller.dispose);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    void submit() => Navigator.of(context).pop(_controller.text);
    return ResponsiveAlertDialog(
      title: Text(l10n.fileHubArchivePassword),
      content: TextField(
        controller: _controller,
        autofocus: true,
        obscureText: true,
        onSubmitted: (_) => submit(),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
        ),
        FilledButton(
          onPressed: submit,
          child: Text(MaterialLocalizations.of(context).okButtonLabel),
        ),
      ],
    );
  }
}
