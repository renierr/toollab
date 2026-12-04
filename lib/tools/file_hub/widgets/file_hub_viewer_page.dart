import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/l10n/app_localizations.dart';

import '../file_hub_state.dart';
import '../hub_handlers.dart';
import 'viewers/hub_archive_viewer.dart';
import 'viewers/hub_calendar_viewer.dart';
import 'viewers/hub_certificate_viewer.dart';
import 'viewers/hub_contacts_viewer.dart';
import 'viewers/hub_email_viewer.dart';
import 'viewers/hub_json_viewer.dart';
import 'viewers/hub_table_viewer.dart';
import 'viewers/hub_track_viewer.dart';

class FileHubViewerPage extends StatelessWidget {
  final int entryId;
  final HubViewerKind kind;
  final String path;

  const FileHubViewerPage({
    super.key,
    required this.entryId,
    required this.kind,
    required this.path,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = context.select<FileHubState, String>(
      (s) => s.byId(entryId)?.name ?? kind.label(l10n),
    );
    final mime = context.select<FileHubState, String>(
      (s) => s.byId(entryId)?.effectiveMime ?? '',
    );
    return Scaffold(
      appBar: AppBar(title: Text(name)),
      body: SafeArea(
        child: switch (kind) {
          HubViewerKind.email => HubEmailViewer(entryId: entryId, path: path),
          HubViewerKind.archive => HubArchiveViewer(
            entryId: entryId,
            path: path,
            name: name,
            mimeType: mime,
          ),
          HubViewerKind.calendar => HubCalendarViewer(path: path),
          HubViewerKind.contacts => HubContactsViewer(path: path),
          HubViewerKind.certificate => HubCertificateViewer(path: path),
          HubViewerKind.track => HubTrackViewer(path: path),
          HubViewerKind.table => HubTableViewer(path: path),
          HubViewerKind.json => HubJsonViewer(path: path),
        },
      ),
    );
  }
}
