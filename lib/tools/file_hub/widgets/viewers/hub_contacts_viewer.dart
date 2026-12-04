import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/widgets/readable_width.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../formats/vcard_parser.dart';
import 'hub_field_row.dart';
import 'hub_parsed_view.dart';
import 'hub_viewer_message.dart';

List<VCard> _parse(Uint8List bytes) => VCardParser.parse(bytes);

class HubContactsViewer extends StatelessWidget {
  final String path;

  const HubContactsViewer({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return HubParsedView<List<VCard>>(
      path: path,
      parse: _parse,
      builder: (context, cards) => cards.isEmpty
          ? HubViewerMessage(
              icon: Icons.person_off_outlined,
              message: l10n.fileHubContactsEmpty,
            )
          : ReadableScrollPadding(
              padding: const EdgeInsets.all(12),
              builder: (context, padding) => ListView.builder(
                padding: padding,
                itemCount: cards.length,
                itemBuilder: (context, i) => _ContactCard(card: cards[i]),
              ),
            ),
    );
  }
}

class _ContactCard extends StatelessWidget {
  final VCard card;

  const _ContactCard({required this.card});

  static String _label(String fallback, List<String> types) {
    final shown = types.where((t) => t != 'pref' && t != 'voice').toList();
    return shown.isEmpty ? fallback : '$fallback (${shown.join(', ')})';
  }

  static Future<void> _launch(String scheme, String value) async {
    await launchUrl(Uri(scheme: scheme, path: value.replaceAll(' ', '')));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final photo = card.photo;
    final name = card.formattedName.isEmpty
        ? l10n.fileHubContactsUnnamed
        : card.formattedName;
    final subtitle = [
      if (card.title.isNotEmpty) card.title,
      if (card.organization.isNotEmpty) card.organization,
    ].join(' · ');

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundImage: photo == null ? null : MemoryImage(photo),
                  child: photo == null
                      ? Text(name.characters.first.toUpperCase())
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SelectableText(name, style: theme.textTheme.titleMedium),
                      if (subtitle.isNotEmpty)
                        Text(subtitle, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (final phone in card.phones)
              HubFieldRow(
                label: _label(l10n.fileHubContactsPhone, phone.types),
                value: phone.value,
                onTap: () => _launch('tel', phone.value),
              ),
            for (final email in card.emails)
              HubFieldRow(
                label: _label(l10n.fileHubContactsEmail, email.types),
                value: email.value,
                onTap: () => _launch('mailto', email.value),
              ),
            for (final address in card.addresses)
              HubFieldRow(
                label: _label(l10n.fileHubContactsAddress, address.types),
                value: address.value,
              ),
            for (final url in card.urls) HubFieldRow(label: 'URL', value: url),
            if (card.birthday.isNotEmpty)
              HubFieldRow(
                label: l10n.fileHubContactsBirthday,
                value: card.birthday,
              ),
            if (card.note.isNotEmpty)
              HubFieldRow(label: l10n.fileHubContactsNote, value: card.note),
          ],
        ),
      ),
    );
  }
}
