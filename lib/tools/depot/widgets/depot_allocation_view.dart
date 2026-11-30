import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/l10n/app_localizations.dart';

import '../depot_allocation.dart';
import '../depot_colors.dart';
import '../depot_format.dart';
import '../depot_portfolio_labels.dart';
import '../models/depot_holding.dart';
import 'depot_share_breakdown.dart';

/// Share of the portfolio value per main asset kind, with the income split.
class DepotAllocationView extends StatelessWidget {
  final Map<DepotHoldingKind, double> allocation;
  final DepotFormat format;

  const DepotAllocationView({
    super.key,
    required this.allocation,
    required this.format,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final entries = [
      for (final group in depotKindGroups(allocation))
        DepotShareEntry(
          label: DepotPortfolioLabels.kinds(l10n, group.kind),
          value: group.value,
          color: DepotColors.kind(group.kind),
          parts: [
            for (final part in group.parts)
              DepotShareEntry(
                label: DepotPortfolioLabels.kindPart(l10n, part.kind),
                value: part.value,
                color: DepotColors.kind(part.kind),
              ),
          ],
        ),
    ];

    return DepotShareBreakdown(
      title: l10n.depotAllocationTitle,
      entries: entries,
      format: format,
    );
  }
}
