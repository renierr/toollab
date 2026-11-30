import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/theme/theme.dart';

import 'depot_overlap.dart';
import 'dividends/depot_dividend_calendar.dart';
import 'models/depot_holding.dart';

class DepotColors {
  DepotColors._();

  static const Color etc = Color(0xFFB8860B);
  static const Color bond = Color(0xFF7986CB);

  // The two funds of an overlap pair, far apart in hue.
  static const Color overlapFirst = AppTheme.accentBlue;
  static const Color overlapSecond = AppTheme.accentPurple;

  static Color overlap(DepotOverlapLevel level) => switch (level) {
    DepotOverlapLevel.low => AppTheme.statusGreen,
    DepotOverlapLevel.moderate => AppTheme.statusAmber,
    DepotOverlapLevel.high => AppTheme.statusRed,
  };

  /// Alpha of an accumulating part, so it reads as a shade of its main kind.
  static const double accumulatingAlpha = 0.45;

  /// A detailed variant takes its main kind's color, faded when accumulating.
  static Color kind(DepotHoldingKind kind) => switch (kind) {
    DepotHoldingKind.stockDividend ||
    DepotHoldingKind.stockGrowth ||
    DepotHoldingKind.etfDistributing ||
    DepotHoldingKind.etfAccumulating ||
    DepotHoldingKind.fundDistributing ||
    DepotHoldingKind.fundAccumulating =>
      kind.isAccumulating
          ? DepotColors.kind(kind.group).withValues(alpha: accumulatingAlpha)
          : DepotColors.kind(kind.group),
    DepotHoldingKind.stock => AppTheme.accentGreen,
    DepotHoldingKind.etf => AppTheme.accentBlue,
    DepotHoldingKind.etc => etc,
    DepotHoldingKind.fund => AppTheme.accentTeal,
    DepotHoldingKind.bond => bond,
    DepotHoldingKind.crypto => AppTheme.accentAmber,
    DepotHoldingKind.commodity => AppTheme.accentAmberLight,
    DepotHoldingKind.cash => AppTheme.statusOrange,
    DepotHoldingKind.insurance => AppTheme.accentPurple,
    DepotHoldingKind.p2p => AppTheme.accentRed,
    DepotHoldingKind.realEstate => AppTheme.statusRed,
    DepotHoldingKind.other => AppTheme.statusBlue,
  };

  // Green, amber and purple sit far apart in hue, so a stacked bar stays
  // readable at four pixels of height.
  static const Color dividendBooked = AppTheme.accentGreen;
  static const Color dividendMissing = AppTheme.accentAmber;
  static const Color dividendExpected = AppTheme.accentPurple;

  static Color dividend(DepotDividendStatus status) => switch (status) {
    DepotDividendStatus.booked => dividendBooked,
    DepotDividendStatus.missing => dividendMissing,
    DepotDividendStatus.upcoming ||
    DepotDividendStatus.projected => dividendExpected,
  };

  static const _weightPalette = [
    AppTheme.accentBlue,
    AppTheme.accentRed,
    AppTheme.accentTeal,
    AppTheme.accentPurple,
    AppTheme.accentAmber,
    AppTheme.accentGreen,
    AppTheme.accentAmberLight,
  ];

  static Color weight(int index, int count) {
    final slot =
        index == count - 1 && index > 0 && index % _weightPalette.length == 0
        ? 1
        : index % _weightPalette.length;
    return _weightPalette[slot];
  }

  /// A stable color per holding, spread around the hue circle so neighbours
  /// in the list rarely look alike.
  static Color holding(String seed) {
    var hash = 0;
    for (final unit in seed.codeUnits) {
      hash = (hash * 31 + unit) & 0x7fffffff;
    }
    // Golden-angle steps keep consecutive hashes far apart in hue.
    final hue = (hash * 137.508) % 360;
    return HSLColor.fromAHSL(1, hue, 0.55, 0.58).toColor();
  }
}
