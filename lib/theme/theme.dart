import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color accentBlue = Color(0xFF4FC3F7);
  static const Color accentGreen = Color(0xFF66BB6A);
  static const Color accentAmber = Color(0xFFFFCA28);
  static const Color accentAmberLight = Color(0xFFF57C00);
  static const Color accentRed = Color(0xFFEF5350);
  static const Color accentPurple = Color(0xFFAB47BC);
  static const Color accentTeal = Color(0xFF26A69A);

  static const Color statusGreen = Color(0xFF66BB6A);
  static const Color statusAmber = Color(0xFFFFCA28);
  static const Color statusRed = Color(0xFFEF5350);
  static const Color statusBlue = Color(0xFF4FC3F7);
  static const Color statusOrange = Color(0xFFFF9800);
  static const Color favoriteStar = Color(0xFFFFCA28);

  // Null on Linux/Android so fontconfig skips scanning for Windows fonts.
  static List<String>? get monospaceFontFallback =>
      defaultTargetPlatform == TargetPlatform.windows
      ? const ['Consolas', 'Courier New']
      : null;

  /// Focus overlay that still reads from across a room. Only keyboard and
  /// D-pad navigation show it, so a stronger value costs touch users nothing.
  static Color get focusColor => accentBlue.withValues(alpha: 0.35);

  // Long explanations stay readable on wide windows and clear of the edge.
  static const tooltipConstraints = BoxConstraints(maxWidth: 360);
  static const tooltipMargin = EdgeInsets.all(16);

  // Mirrored for legacy-Material packages in LegacyMaterialBridge.
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: accentBlue,
    brightness: Brightness.light,
    focusColor: focusColor,
    appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
    tooltipTheme: const TooltipThemeData(
      constraints: tooltipConstraints,
      margin: tooltipMargin,
    ),
    cardTheme: CardThemeData(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );

  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: accentBlue,
    brightness: Brightness.dark,
    focusColor: focusColor,
    appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
    tooltipTheme: const TooltipThemeData(
      constraints: tooltipConstraints,
      margin: tooltipMargin,
    ),
    cardTheme: CardThemeData(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
  );
}
