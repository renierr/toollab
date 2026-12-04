import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/widgets/info_card.dart';
import 'package:tool_lab/widgets/readable_width.dart';
import 'package:tool_lab/widgets/status_badge.dart';

import '../../formats/x509_parser.dart';
import 'hub_field_row.dart';
import 'hub_parsed_view.dart';

X509Bundle _parse(Uint8List bytes) => X509Parser.parse(bytes);

class HubCertificateViewer extends StatelessWidget {
  final String path;

  const HubCertificateViewer({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return HubParsedView<X509Bundle>(
      path: path,
      parse: _parse,
      builder: (context, bundle) => ReadableScrollPadding(
        padding: const EdgeInsets.all(12),
        builder: (context, padding) => ListView(
          padding: padding,
          children: [
            for (final cert in bundle.certificates)
              _CertificateCard(certificate: cert),
            for (final block in bundle.otherBlocks)
              ListTile(
                leading: const Icon(Icons.key_outlined),
                title: Text(block.label),
                subtitle: Text(
                  l10n.fileHubCertBlockHidden(
                    FormatHelper.fileSize(block.byteLength),
                  ),
                ),
              ),
            for (final error in bundle.errors)
              ListTile(
                leading: const Icon(Icons.error_outline),
                title: Text(l10n.fileHubParseFailed(error)),
              ),
          ],
        ),
      ),
    );
  }
}

class _CertificateCard extends StatelessWidget {
  final X509Certificate certificate;

  const _CertificateCard({required this.certificate});

  static String _dn(List<(String, String)> name) =>
      name.map((a) => '${a.$1}=${a.$2}').join(', ');

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cert = certificate;
    final now = DateTime.now().toUtc();
    final notBefore = cert.notBefore;
    final notAfter = cert.notAfter;
    final (statusLabel, statusColor) = notAfter != null && now.isAfter(notAfter)
        ? (l10n.fileHubCertExpired, AppTheme.statusRed)
        : notBefore != null && now.isBefore(notBefore)
        ? (l10n.fileHubCertNotYetValid, AppTheme.statusAmber)
        : (l10n.fileHubCertValid, AppTheme.statusGreen);
    final bits = cert.publicKeyBits;

    return InfoCard(
      icon: Icons.verified_user_outlined,
      title: cert.commonName,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              StatusBadge(label: statusLabel, color: statusColor),
              if (cert.isCa == true)
                const StatusBadge(label: 'CA', color: AppTheme.accentBlue),
              if (cert.selfSigned)
                StatusBadge(
                  label: l10n.fileHubCertSelfSigned,
                  color: AppTheme.accentPurple,
                ),
            ],
          ),
          const SizedBox(height: 8),
          HubFieldRow(label: l10n.fileHubCertSubject, value: _dn(cert.subject)),
          HubFieldRow(label: l10n.fileHubCertIssuer, value: _dn(cert.issuer)),
          HubFieldRow(
            label: l10n.fileHubCertValidity,
            value: [
              if (notBefore != null) FormatHelper.dateTime(notBefore.toLocal()),
              if (notAfter != null) FormatHelper.dateTime(notAfter.toLocal()),
            ].join(' – '),
          ),
          if (cert.subjectAltNames.isNotEmpty)
            HubFieldRow(
              label: l10n.fileHubCertAltNames,
              value: cert.subjectAltNames.join('\n'),
            ),
          HubFieldRow(
            label: l10n.fileHubCertKey,
            value: bits == null
                ? cert.publicKeyAlgorithm
                : '${cert.publicKeyAlgorithm} · $bits bit',
          ),
          HubFieldRow(
            label: l10n.fileHubCertSignature,
            value: cert.signatureAlgorithm,
          ),
          HubFieldRow(
            label: l10n.fileHubCertSerial,
            value: '${cert.serialHex} (v${cert.version})',
          ),
          HubFieldRow(label: 'SHA-256', value: cert.sha256Fingerprint),
          HubFieldRow(label: 'SHA-1', value: cert.sha1Fingerprint),
        ],
      ),
    );
  }
}
