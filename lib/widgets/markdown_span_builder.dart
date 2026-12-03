import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/theme/theme.dart';

class MarkdownSpanBuilder {
  final Color accentColor;

  MarkdownSpanBuilder({this.accentColor = AppTheme.accentTeal});

  static final _trailingSpaces = RegExp(r'([ \t]+)$');
  static final _header = RegExp(r'^(#{1,6})(\s+)(.*)$');
  static final _bullet = RegExp(
    r'^(\s*)([-*+]\s+\[([ xX])\]\s+|[-*+]\s+)(.*)$',
  );
  static final _ordered = RegExp(r'^(\s*)(\d+\.\s+)(.*)$');
  static final _inlineCode = RegExp(r'`([^`\n]+)`');
  static final _link = RegExp(r'\[([^\]\n]+)\]\(([^)\n]+)\)');
  static final _bold = RegExp(r'\*\*([^*]+)\*\*|__([^_]+)__');
  static final _italic = RegExp(r'\*([^*]+)\*|_([^_]+)_');
  static final _strike = RegExp(r'~~([^~]+)~~');

  /// Spans of the previous build by (in code block, line). A keystroke
  /// changes one line, so all others are reused instead of re-parsed.
  Map<(bool, String), TextSpan> _lineCache = {};
  ThemeData? _cacheTheme;
  TextStyle? _cacheStyle;

  TextSpan buildTextSpan({
    required BuildContext context,
    required String text,
    TextStyle? style,
  }) {
    final theme = Theme.of(context);
    final baseTextStyle =
        style ?? theme.textTheme.bodyMedium ?? const TextStyle();
    final previous =
        identical(theme, _cacheTheme) && baseTextStyle == _cacheStyle
        ? _lineCache
        : const <(bool, String), TextSpan>{};
    final cache = <(bool, String), TextSpan>{};
    final newline = TextSpan(text: '\n', style: baseTextStyle);

    final lines = text.split('\n');
    final spans = <TextSpan>[];
    bool inCodeBlock = false;

    for (int i = 0; i < lines.length; i++) {
      final line = lines[i];
      final isLastLine = i == lines.length - 1;
      final isFence = line.trimLeft().startsWith('```');
      final key = (inCodeBlock, line);
      if (isFence) inCodeBlock = !inCodeBlock;
      final cached = previous[key] ?? cache[key];
      if (cached != null) {
        cache[key] = cached;
        spans.add(cached);
        if (!isLastLine) spans.add(newline);
        continue;
      }

      // Extract trailing spaces to prevent cursor layout issues on styled spans
      final trailingMatch = _trailingSpaces.firstMatch(line);
      final String trailingSpaces;
      final String styledPart;
      if (trailingMatch != null) {
        trailingSpaces = trailingMatch.group(1)!;
        styledPart = line.substring(0, line.length - trailingSpaces.length);
      } else {
        trailingSpaces = '';
        styledPart = line;
      }

      TextSpan? lineSpan;

      if (isFence) {
        lineSpan = _styleCodeBlockLine(styledPart, baseTextStyle, theme);
      } else if (key.$1) {
        lineSpan = _styleCodeLine(styledPart, baseTextStyle, theme);
      } else {
        final headerMatch = _header.firstMatch(styledPart);
        if (headerMatch != null) {
          final hashes = headerMatch.group(1)!;
          final gap = headerMatch.group(2)!;
          final content = headerMatch.group(3)!;
          lineSpan = _buildHeaderLine(
            hashes,
            gap,
            content,
            hashes.length,
            baseTextStyle,
            theme,
          );
        } else if (styledPart.startsWith('> ')) {
          final content = styledPart.substring(2);
          lineSpan = _buildBlockquoteLine(
            styledPart,
            content,
            baseTextStyle,
            theme,
          );
        } else {
          final bulletMatch = _bullet.firstMatch(styledPart);
          if (bulletMatch != null) {
            final prefix = bulletMatch.group(1) ?? '';
            final marker = bulletMatch.group(2) ?? '';
            final checkboxVal = bulletMatch.group(3);
            final content = bulletMatch.group(4) ?? '';
            lineSpan = _buildListLine(
              prefix,
              marker,
              checkboxVal,
              content,
              baseTextStyle,
              theme,
            );
          } else {
            final orderedMatch = _ordered.firstMatch(styledPart);
            if (orderedMatch != null) {
              final prefix = orderedMatch.group(1) ?? '';
              final marker = orderedMatch.group(2) ?? '';
              final content = orderedMatch.group(3) ?? '';
              lineSpan = _buildListLine(
                prefix,
                marker,
                null,
                content,
                baseTextStyle,
                theme,
              );
            }
          }
        }

        lineSpan ??= TextSpan(
          children: _parseInlineStyles(styledPart, baseTextStyle, theme),
        );
      }

      final finalSpan = trailingSpaces.isNotEmpty
          ? TextSpan(
              children: [
                lineSpan,
                TextSpan(text: trailingSpaces, style: baseTextStyle),
              ],
            )
          : lineSpan;

      cache[key] = finalSpan;
      spans.add(finalSpan);
      if (!isLastLine) spans.add(newline);
    }

    _lineCache = cache;
    _cacheTheme = theme;
    _cacheStyle = baseTextStyle;
    return TextSpan(children: spans);
  }

  TextSpan _styleCodeBlockLine(
    String line,
    TextStyle baseStyle,
    ThemeData theme,
  ) {
    final fadedColor = theme.colorScheme.onSurface.withValues(alpha: 0.5);
    return TextSpan(
      text: line,
      style: TextStyle(
        fontFamily: 'monospace',
        fontFamilyFallback: AppTheme.monospaceFontFallback,
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: fadedColor,
        backgroundColor: theme.colorScheme.onSurface.withValues(alpha: 0.18),
      ),
    );
  }

  TextSpan _styleCodeLine(String line, TextStyle baseStyle, ThemeData theme) {
    return TextSpan(
      text: line,
      style: TextStyle(
        fontFamily: 'monospace',
        fontFamilyFallback: AppTheme.monospaceFontFallback,
        fontSize: 14,
        color: theme.colorScheme.onSurface.withValues(alpha: 0.85),
        backgroundColor: theme.colorScheme.onSurface.withValues(alpha: 0.08),
      ),
    );
  }

  TextSpan _buildHeaderLine(
    String hashPrefix,
    String gap,
    String content,
    int level,
    TextStyle baseStyle,
    ThemeData theme,
  ) {
    final fadedColor = theme.colorScheme.onSurface.withValues(alpha: 0.25);

    TextStyle headerStyle;
    switch (level) {
      case 1:
        headerStyle =
            theme.textTheme.headlineMedium?.copyWith(color: accentColor) ??
            baseStyle;
        break;
      case 2:
        headerStyle = theme.textTheme.headlineSmall ?? baseStyle;
        break;
      case 3:
        headerStyle = theme.textTheme.titleLarge ?? baseStyle;
        break;
      case 4:
        headerStyle = theme.textTheme.titleMedium ?? baseStyle;
        break;
      case 5:
        headerStyle = theme.textTheme.titleSmall ?? baseStyle;
        break;
      case 6:
      default:
        headerStyle = theme.textTheme.bodyLarge ?? baseStyle;
        break;
    }

    headerStyle = baseStyle
        .merge(headerStyle)
        .copyWith(fontWeight: FontWeight.bold, height: 1.2);

    return TextSpan(
      children: [
        TextSpan(
          text: '$hashPrefix$gap',
          style: headerStyle.copyWith(color: fadedColor),
        ),
        ..._parseInlineStyles(content, headerStyle, theme),
      ],
    );
  }

  TextSpan _buildBlockquoteLine(
    String fullLine,
    String content,
    TextStyle baseStyle,
    ThemeData theme,
  ) {
    final blockquoteStyle = baseStyle.copyWith(
      fontStyle: FontStyle.italic,
      color: theme.colorScheme.onSurfaceVariant,
    );

    return TextSpan(
      children: [
        TextSpan(
          text: '> ',
          style: TextStyle(color: accentColor, fontWeight: FontWeight.bold),
        ),
        ..._parseInlineStyles(content, blockquoteStyle, theme),
      ],
    );
  }

  static final _checkboxMarker = RegExp(r'^([-*+])(\s+)(\[)([ xX])(\])(\s+)$');

  TextSpan _buildListLine(
    String indent,
    String marker,
    String? checkboxVal,
    String content,
    TextStyle baseStyle,
    ThemeData theme,
  ) {
    final markerStyle = TextStyle(
      color: accentColor,
      fontWeight: FontWeight.bold,
    );

    final List<TextSpan> children = [];
    if (indent.isNotEmpty) {
      children.add(TextSpan(text: indent, style: baseStyle));
    }

    final checkboxParts = checkboxVal == null
        ? null
        : _checkboxMarker.firstMatch(marker);

    if (checkboxParts != null) {
      final isChecked = checkboxVal!.toLowerCase() == 'x';
      final bracketColor = theme.colorScheme.onSurface.withValues(alpha: 0.35);
      final checkColor = isChecked
          ? AppTheme.statusGreen
          : theme.colorScheme.onSurface.withValues(alpha: 0.35);

      children.add(
        TextSpan(
          text: '${checkboxParts.group(1)}${checkboxParts.group(2)}',
          style: markerStyle,
        ),
      );
      children.add(
        TextSpan(
          text: checkboxParts.group(3),
          style: TextStyle(color: bracketColor),
        ),
      );
      children.add(
        TextSpan(
          text: checkboxParts.group(4),
          style: TextStyle(color: checkColor, fontWeight: FontWeight.bold),
        ),
      );
      children.add(
        TextSpan(
          text: '${checkboxParts.group(5)}${checkboxParts.group(6)}',
          style: TextStyle(color: bracketColor),
        ),
      );
    } else {
      children.add(TextSpan(text: marker, style: markerStyle));
    }

    children.addAll(_parseInlineStyles(content, baseStyle, theme));
    return TextSpan(children: children);
  }

  List<TextSpan> _parseInlineStyles(
    String lineText,
    TextStyle baseStyle,
    ThemeData theme,
  ) {
    if (lineText.isEmpty) return [];

    final fadedColor = theme.colorScheme.onSurface.withValues(alpha: 0.35);
    final codeStyle = TextStyle(
      fontFamily: 'monospace',
      fontFamilyFallback: AppTheme.monospaceFontFallback,
      fontSize: (baseStyle.fontSize ?? 14) * 0.9,
      color: theme.colorScheme.onSurface,
      backgroundColor: theme.colorScheme.onSurface.withValues(alpha: 0.22),
    );

    List<_Segment> segments = [_Segment(lineText, baseStyle, isLocked: false)];

    segments = _applyRegexRule(segments, _inlineCode, (match) {
      final content = match.group(1)!;
      return [
        _Segment('`', codeStyle.copyWith(color: fadedColor), isLocked: true),
        _Segment(content, codeStyle, isLocked: true),
        _Segment('`', codeStyle.copyWith(color: fadedColor), isLocked: true),
      ];
    });

    segments = _applyRegexRule(segments, _link, (match) {
      final linkText = match.group(1)!;
      final url = match.group(2)!;

      final linkTextStyle = baseStyle.copyWith(
        color: accentColor,
        decoration: TextDecoration.underline,
        decorationColor: accentColor,
      );
      final linkMarkerStyle = TextStyle(color: fadedColor);

      return [
        _Segment('[', linkMarkerStyle, isLocked: true),
        _Segment(linkText, linkTextStyle, isLocked: false),
        _Segment('](', linkMarkerStyle, isLocked: true),
        _Segment(url, linkMarkerStyle, isLocked: true),
        _Segment(')', linkMarkerStyle, isLocked: true),
      ];
    });

    segments = _applyRegexRule(segments, _bold, (match) {
      final content = match.group(1) ?? match.group(2) ?? '';
      final marker = match.group(0)!.substring(0, 2);

      return [
        _Segment(marker, TextStyle(color: fadedColor), isLocked: true),
        _Segment(
          content,
          const TextStyle(fontWeight: FontWeight.bold),
          isLocked: false,
        ),
        _Segment(marker, TextStyle(color: fadedColor), isLocked: true),
      ];
    });

    segments = _applyRegexRule(segments, _italic, (match) {
      final content = match.group(1) ?? match.group(2) ?? '';
      final marker = match.group(0)!.substring(0, 1);

      return [
        _Segment(marker, TextStyle(color: fadedColor), isLocked: true),
        _Segment(
          content,
          const TextStyle(fontStyle: FontStyle.italic),
          isLocked: false,
        ),
        _Segment(marker, TextStyle(color: fadedColor), isLocked: true),
      ];
    });

    segments = _applyRegexRule(segments, _strike, (match) {
      final content = match.group(1)!;
      return [
        _Segment('~~', TextStyle(color: fadedColor), isLocked: true),
        _Segment(
          content,
          const TextStyle(decoration: TextDecoration.lineThrough),
          isLocked: false,
        ),
        _Segment('~~', TextStyle(color: fadedColor), isLocked: true),
      ];
    });

    return segments.map((seg) {
      return TextSpan(text: seg.text, style: seg.style);
    }).toList();
  }

  List<_Segment> _applyRegexRule(
    List<_Segment> segments,
    RegExp regex,
    List<_Segment> Function(Match match) replaceBuilder,
  ) {
    final List<_Segment> result = [];

    for (final seg in segments) {
      if (seg.isLocked || seg.text.isEmpty) {
        result.add(seg);
        continue;
      }

      final matches = regex.allMatches(seg.text);
      if (matches.isEmpty) {
        result.add(seg);
        continue;
      }

      int lastIndex = 0;
      for (final match in matches) {
        if (match.start > lastIndex) {
          result.add(
            _Segment(
              seg.text.substring(lastIndex, match.start),
              seg.style,
              isLocked: false,
            ),
          );
        }

        final replacement = replaceBuilder(match);
        for (final repSeg in replacement) {
          final mergedStyle = seg.style.merge(repSeg.style);
          result.add(
            _Segment(repSeg.text, mergedStyle, isLocked: repSeg.isLocked),
          );
        }

        lastIndex = match.end;
      }

      if (lastIndex < seg.text.length) {
        result.add(
          _Segment(seg.text.substring(lastIndex), seg.style, isLocked: false),
        );
      }
    }

    return result;
  }
}

class _Segment {
  final String text;
  final TextStyle style;
  final bool isLocked;

  _Segment(this.text, this.style, {this.isLocked = false});
}
