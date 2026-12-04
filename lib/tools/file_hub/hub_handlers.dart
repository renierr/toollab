import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/core/tool_model.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/services/sharing_service.dart';
import 'package:tool_lab/tools/text_editor/config.dart';

import 'config.dart';
import 'formats/archive_reader.dart';
import 'hub_entry.dart';

/// Formats the hub renders itself, for files no tool covers.
enum HubViewerKind {
  email(Icons.mail_outline, {'eml'}, {'message/rfc822'}),
  archive(Icons.folder_zip_outlined, {}, {}),
  calendar(Icons.event_outlined, {'ics', 'ical', 'ifb'}, {'text/calendar'}),
  contacts(
    Icons.contacts_outlined,
    {'vcf', 'vcard'},
    {'text/vcard', 'text/x-vcard', 'text/directory'},
  ),
  certificate(
    Icons.verified_user_outlined,
    {'pem', 'crt', 'cer', 'der'},
    {
      'application/x-x509-ca-cert',
      'application/pkix-cert',
      'application/x-pem-file',
      'application/x-x509-user-cert',
    },
  ),
  track(Icons.route_outlined, {'gpx'}, {'application/gpx+xml'}),
  table(
    Icons.table_chart_outlined,
    {'csv', 'tsv'},
    {'text/csv', 'text/comma-separated-values', 'text/tab-separated-values'},
  ),
  json(Icons.data_object, {'json', 'geojson'}, {'application/json'});

  final IconData icon;
  final Set<String> extensions;
  final Set<String> mimeTypes;

  const HubViewerKind(this.icon, this.extensions, this.mimeTypes);

  bool accepts(HubEntry entry) {
    if (this == archive) {
      return ArchiveReader.kindFor(entry.name, entry.effectiveMime) != null;
    }
    return extensions.contains(entry.extension) ||
        mimeTypes.contains(entry.effectiveMime);
  }

  String label(AppLocalizations l10n) => switch (this) {
    email => l10n.fileHubViewerEmail,
    archive => l10n.fileHubViewerArchive,
    calendar => l10n.fileHubViewerCalendar,
    contacts => l10n.fileHubViewerContacts,
    certificate => l10n.fileHubViewerCertificate,
    track => l10n.fileHubViewerTrack,
    table => l10n.fileHubViewerTable,
    json => l10n.fileHubViewerJson,
  };
}

sealed class HubHandler {
  const HubHandler();

  /// Stored as the default for a MIME type.
  String get id;
  IconData get icon;
  String label(AppLocalizations l10n);
}

final class HubViewerHandler extends HubHandler {
  final HubViewerKind kind;

  const HubViewerHandler(this.kind);

  @override
  String get id => 'viewer:${kind.name}';

  @override
  IconData get icon => kind.icon;

  @override
  String label(AppLocalizations l10n) => kind.label(l10n);
}

final class HubToolHandler extends HubHandler {
  final ToolModel tool;

  const HubToolHandler(this.tool);

  @override
  String get id => 'tool:${tool.id}';

  @override
  IconData get icon => tool.icon;

  @override
  String label(AppLocalizations l10n) => tool.localizedName(l10n);

  bool get catchAll => tool.shareTarget?.accept.contains('*/*') ?? false;
}

class HubHandlers {
  HubHandlers._();

  /// Own viewers first, then tools; catch-all tools (hex editor) last. Text
  /// that no tool claims by type still gets the text editor.
  static List<HubHandler> forEntry(HubEntry entry) {
    final viewers = [
      for (final kind in HubViewerKind.values)
        if (kind.accepts(entry)) HubViewerHandler(kind),
    ];
    final tools = SharingService.instance
        .getMatchingTools(entry.toSharedFile(streamable: true))
        .where((t) => t.id != FileHubTool.config.id)
        .map(HubToolHandler.new)
        .toList();
    final textEditorId = TextEditorTool.config.id;
    if (entry.looksLikeText && !tools.any((t) => t.tool.id == textEditorId)) {
      tools.add(HubToolHandler(TextEditorTool.config));
    }
    return [
      ...viewers,
      ...tools.where((t) => !t.catchAll),
      ...tools.where((t) => t.catchAll),
    ];
  }

  static HubHandler? byId(HubEntry entry, String? id) =>
      id == null ? null : forEntry(entry).where((h) => h.id == id).firstOrNull;
}
