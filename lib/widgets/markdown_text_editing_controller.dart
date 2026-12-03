import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/widgets/markdown_span_builder.dart';

class MarkdownTextEditingController extends TextEditingController {
  bool showRawSource;
  final Color accentColor;
  late final MarkdownSpanBuilder _spanBuilder;
  bool _rewriting = false;

  static final _listPrefix = RegExp(
    r'^(\s*)([-*+]\s\[[ x]\]\s|[-*+]\s|\d+[.)]\s)',
  );

  MarkdownTextEditingController({
    super.text,
    this.showRawSource = false,
    this.accentColor = AppTheme.accentTeal,
  }) {
    _spanBuilder = MarkdownSpanBuilder(accentColor: accentColor);
  }

  // List continuation runs off the incoming value, not a key event: Android's
  // soft Enter is inserted by the engine and never reaches the key handler.
  @override
  set value(TextEditingValue newValue) {
    if (_rewriting) {
      super.value = newValue;
      return;
    }
    _rewriting = true;
    super.value = _continueList(value, newValue) ?? newValue;
    _rewriting = false;
  }

  TextEditingValue? _continueList(TextEditingValue old, TextEditingValue next) {
    final selection = next.selection;
    if (!selection.isCollapsed) return null;

    final cursor = selection.baseOffset;
    final text = next.text;
    if (cursor < 2 || text.length != old.text.length + 1) return null;
    if (text[cursor - 1] != '\n') return null;
    if (text.substring(0, cursor - 1) + text.substring(cursor) != old.text) {
      return null;
    }

    final newlinePos = cursor - 1;
    final lineStart = text.lastIndexOf('\n', newlinePos - 1) + 1;
    final match = _listPrefix.firstMatch(text.substring(lineStart, newlinePos));
    if (match == null) return null;

    final prefix = match.group(0)!;
    final rest = text.substring(lineStart + prefix.length, newlinePos);
    final after = text.substring(cursor);

    if (rest.trim().isEmpty) {
      final before = text.substring(0, lineStart);
      return TextEditingValue(
        text: '$before\n$after',
        selection: TextSelection.collapsed(offset: before.length + 1),
      );
    }

    return TextEditingValue(
      text: '${text.substring(0, cursor)}$prefix$after',
      selection: TextSelection.collapsed(offset: cursor + prefix.length),
    );
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    if (showRawSource) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }

    final span = _spanBuilder.buildTextSpan(
      context: context,
      text: text,
      style: style,
    );
    if (!withComposing ||
        !value.isComposingRangeValid ||
        value.composing.isCollapsed) {
      return span;
    }
    return _applyComposingUnderline(span, value.composing);
  }

  static TextSpan _applyComposingUnderline(TextSpan root, TextRange composing) {
    final start = composing.start;
    final end = composing.end;
    var offset = 0;

    TextSpan visit(TextSpan span) {
      final text = span.text;
      List<TextSpan>? nextChildren;
      String? nextText = text;
      var changed = false;

      if (text != null && text.isNotEmpty) {
        final spanStart = offset;
        final spanEnd = offset + text.length;
        offset = spanEnd;
        if (spanEnd > start && spanStart < end) {
          final localStart = (start - spanStart).clamp(0, text.length);
          final localEnd = (end - spanStart).clamp(0, text.length);
          final baseStyle = span.style ?? const TextStyle();
          final underlined = baseStyle.merge(
            const TextStyle(decoration: TextDecoration.underline),
          );
          final parts = <TextSpan>[
            if (localStart > 0)
              TextSpan(text: text.substring(0, localStart), style: span.style),
            TextSpan(
              text: text.substring(localStart, localEnd),
              style: underlined,
            ),
            if (localEnd < text.length)
              TextSpan(text: text.substring(localEnd), style: span.style),
          ];
          if (span.children == null || span.children!.isEmpty) {
            return parts.length == 1 ? parts.first : TextSpan(children: parts);
          }
          nextText = null;
          nextChildren = [
            ...parts,
            for (final child in span.children!)
              if (child is TextSpan) visit(child),
          ];
          changed = true;
        }
      }

      if (!changed && span.children != null) {
        nextChildren = [
          for (final child in span.children!)
            if (child is TextSpan) visit(child),
        ];
        changed = true;
      }

      if (!changed) return span;
      return TextSpan(
        text: nextText,
        style: span.style,
        children: nextChildren,
      );
    }

    return visit(root);
  }
}
