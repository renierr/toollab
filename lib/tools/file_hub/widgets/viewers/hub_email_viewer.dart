import 'dart:typed_data';

import 'package:html2md/html2md.dart' as html2md;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/widgets/collapsible_section.dart';
import 'package:tool_lab/widgets/markdown_view.dart';
import 'package:tool_lab/widgets/readable_width.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../config.dart';
import '../../file_hub_opener.dart';
import '../../file_hub_state.dart';
import '../../formats/eml/eml_parser.dart';
import '../file_hub_file_icon.dart';
import 'hub_field_row.dart';
import 'hub_parsed_view.dart';

EmlMessage _parse(Uint8List bytes) => EmlParser.parse(bytes);

class HubEmailViewer extends StatelessWidget {
  final int entryId;
  final String path;

  const HubEmailViewer({super.key, required this.entryId, required this.path});

  @override
  Widget build(BuildContext context) {
    return HubParsedView<EmlMessage>(
      path: path,
      parse: _parse,
      builder: (context, message) =>
          _EmailContent(message: message, entryId: entryId),
    );
  }
}

class _EmailContent extends StatefulWidget {
  final EmlMessage message;
  final int entryId;

  const _EmailContent({required this.message, required this.entryId});

  @override
  State<_EmailContent> createState() => _EmailContentState();
}

class _EmailContentState extends State<_EmailContent> {
  late bool _showHtml = widget.message.htmlBody != null;
  bool _imagesOnce = false;

  static final RegExp _remoteImage = RegExp(
    r'!\[([^\]]*)\]\(((?:https?:)?//[^)\s]+)[^)]*\)',
  );
  static final RegExp _cidImage = RegExp(r'!\[[^\]]*\]\(cid:[^)]*\)');

  /// Remote images are tracking pixels as often as content: off unless allowed.
  String _markdown(String html, bool allowRemote) {
    var md = html2md.convert(html).replaceAll(_cidImage, '');
    if (!allowRemote) {
      md = md.replaceAllMapped(
        _remoteImage,
        (m) => m[1]!.trim().isEmpty ? '' : '_[${m[1]}]_',
      );
    }
    return md;
  }

  bool _hasRemoteImages(String html) => RegExp(
    r'<img[^>]+src=["\x27]?(https?:)?//',
    caseSensitive: false,
  ).hasMatch(html);

  Future<void> _openLink(String url) async {
    final uri = Uri.tryParse(url);
    if (uri == null) return;
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final message = widget.message;
    final html = message.htmlBody;
    final text = message.textBody;
    final allowRemote =
        _imagesOnce ||
        context.select<FileHubState, bool>((s) => s.remoteImages);
    final date = message.date;

    return ReadableScrollPadding(
      padding: const EdgeInsets.all(16),
      builder: (context, padding) => ListView(
        padding: padding,
        children: [
          SelectableText(
            message.subject.isEmpty ? l10n.fileHubNoSubject : message.subject,
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          if (message.from.isNotEmpty)
            HubFieldRow(label: l10n.fileHubMailFrom, value: message.from),
          if (message.to.isNotEmpty)
            HubFieldRow(label: l10n.fileHubMailTo, value: message.to),
          if (message.cc.isNotEmpty)
            HubFieldRow(label: l10n.fileHubMailCc, value: message.cc),
          if (message.replyTo.isNotEmpty)
            HubFieldRow(label: l10n.fileHubMailReplyTo, value: message.replyTo),
          if (message.dateRaw.isNotEmpty)
            HubFieldRow(
              label: l10n.fileHubMailDate,
              value: date == null
                  ? message.dateRaw
                  : FormatHelper.dateTime(date.toLocal()),
            ),
          if (message.attachments.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              l10n.fileHubAttachments(message.attachments.length),
              style: theme.textTheme.titleSmall,
            ),
            for (final attachment in message.attachments)
              _AttachmentTile(attachment: attachment, parentId: widget.entryId),
          ],
          const Divider(height: 32),
          if (html != null && text != null)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: SegmentedButton<bool>(
                segments: [
                  ButtonSegment(value: true, label: Text(l10n.fileHubMailHtml)),
                  ButtonSegment(
                    value: false,
                    label: Text(l10n.fileHubMailText),
                  ),
                ],
                selected: {_showHtml},
                onSelectionChanged: (s) => setState(() => _showHtml = s.first),
              ),
            ),
          if (_showHtml &&
              html != null &&
              !allowRemote &&
              _hasRemoteImages(html))
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                children: [
                  Icon(
                    Icons.image_not_supported_outlined,
                    color: theme.hintColor,
                  ),
                  const SizedBox(width: 8),
                  Expanded(child: Text(l10n.fileHubRemoteImagesBlocked)),
                  TextButton(
                    onPressed: () => setState(() => _imagesOnce = true),
                    child: Text(l10n.fileHubLoadImages),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 8),
          if (_showHtml && html != null)
            MarkdownView(
              data: _markdown(html, allowRemote),
              accentColor: FileHubTool.config.accentColor,
              onLinkTap: _openLink,
            )
          else if (text != null)
            SelectableText(text)
          else
            Text(
              l10n.fileHubMailNoBody,
              style: TextStyle(color: theme.hintColor),
            ),
          const SizedBox(height: 16),
          CollapsibleSection(
            icon: Icons.list_alt,
            title: l10n.fileHubMailHeaders,
            initiallyExpanded: false,
            child: SelectableText(
              message.headers.map((h) => '${h.$1}: ${h.$2}').join('\n'),
              style: theme.textTheme.bodySmall?.copyWith(
                fontFamily: 'monospace',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AttachmentTile extends StatelessWidget {
  final EmlAttachment attachment;
  final int parentId;

  const _AttachmentTile({required this.attachment, required this.parentId});

  Future<void> _open(BuildContext context) async {
    final state = context.read<FileHubState>();
    final parent = state.byId(parentId);
    if (parent == null) return;
    final entry = await state.addBytes(
      attachment.name,
      attachment.bytes,
      parent: parent,
      mimeType: attachment.mimeType,
    );
    if (!context.mounted) return;
    await FileHubOpener.openDefaultOrDetails(context, entry);
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: FileHubFileIcon(mime: attachment.mimeType),
      title: Text(
        attachment.name,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        '${FormatHelper.fileSize(attachment.bytes.length)} · ${attachment.mimeType}',
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _open(context),
    );
  }
}
