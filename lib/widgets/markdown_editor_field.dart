import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/helpers/clipboard_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/widgets/markdown_text_editing_controller.dart';
import 'package:tool_lab/widgets/markdown_view.dart';

/// Multi-line Markdown editor with formatting toolbar, paste-as-Markdown,
/// raw syntax toggle and live preview toggle.
class MarkdownEditorField extends StatefulWidget {
  final MarkdownTextEditingController controller;
  final String label;
  final String hint;
  final int minLines;
  final Color accentColor;

  const MarkdownEditorField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.minLines = 5,
    this.accentColor = AppTheme.accentBlue,
  });

  @override
  State<MarkdownEditorField> createState() => _MarkdownEditorFieldState();
}

class _MarkdownEditorFieldState extends State<MarkdownEditorField> {
  bool _preview = false;

  void _insertText(String insertion) {
    final text = widget.controller.text;
    final sel = widget.controller.selection;
    final start = sel.isValid ? sel.start : text.length;
    final end = sel.isValid ? sel.end : text.length;
    widget.controller.value = TextEditingValue(
      text: text.replaceRange(start, end, insertion),
      selection: TextSelection.collapsed(offset: start + insertion.length),
    );
  }

  Future<void> _pasteAsMarkdown() async {
    final l10n = AppLocalizations.of(context);
    final md = await ClipboardHelper.getMarkdown();
    if (!mounted) return;
    if (md == null || md.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(l10n.markdownPasteEmpty)));
      return;
    }
    if (_preview) setState(() => _preview = false);
    _insertText(md);
  }

  void _toggleRawSyntax() {
    setState(() {
      if (_preview) _preview = false;
      widget.controller.showRawSource = !widget.controller.showRawSource;
      // Trigger span rebuild immediately.
      widget.controller.value = widget.controller.value;
    });
  }

  void _wrapSelection(String before, String after) {
    final text = widget.controller.text;
    final sel = widget.controller.selection;
    final start = sel.isValid ? sel.start : text.length;
    final end = sel.isValid ? sel.end : text.length;
    final selected = text.substring(start, end);
    final replacement = '$before$selected$after';
    widget.controller.value = TextEditingValue(
      text: text.replaceRange(start, end, replacement),
      selection: selected.isEmpty
          ? TextSelection.collapsed(offset: start + before.length)
          : TextSelection(
              baseOffset: start + before.length,
              extentOffset: start + before.length + selected.length,
            ),
    );
  }

  void _prefixLine(String prefix) {
    final text = widget.controller.text;
    final sel = widget.controller.selection;
    final pos = sel.isValid ? sel.start : text.length;
    final lineStart = pos == 0 ? 0 : text.lastIndexOf('\n', pos - 1) + 1;
    final updated =
        '${text.substring(0, lineStart)}$prefix${text.substring(lineStart)}';
    widget.controller.value = TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: pos + prefix.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final rawMode = widget.controller.showRawSource;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 4,
          runSpacing: 4,
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              widget.label,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            Wrap(
              spacing: 2,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                TextButton.icon(
                  onPressed: _pasteAsMarkdown,
                  icon: const Icon(Icons.content_paste_go_outlined, size: 16),
                  label: Text(l10n.markdownPasteAsMarkdown),
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                  ),
                ),
                Tooltip(
                  message: l10n.markdownRawSyntax,
                  child: IconButton(
                    onPressed: _toggleRawSyntax,
                    icon: Icon(
                      Icons.code,
                      size: 18,
                      color: rawMode && !_preview
                          ? widget.accentColor
                          : scheme.onSurfaceVariant,
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                ),
                TextButton.icon(
                  onPressed: () => setState(() => _preview = !_preview),
                  icon: Icon(
                    _preview ? Icons.edit_outlined : Icons.visibility_outlined,
                    size: 16,
                  ),
                  label: Text(
                    _preview
                        ? l10n.caseLogMarkdownEdit
                        : l10n.caseLogMarkdownPreview,
                  ),
                  style: TextButton.styleFrom(
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 4),
        Container(
          decoration: BoxDecoration(
            color: scheme.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: scheme.outlineVariant.withValues(alpha: 0.6),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (!_preview)
                Container(
                  color: scheme.surfaceContainerHighest.withValues(alpha: 0.6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _ToolbarBtn(
                          icon: Icons.format_bold,
                          tooltip: l10n.notesToolbarBold,
                          onPressed: () => _wrapSelection('**', '**'),
                        ),
                        _ToolbarBtn(
                          icon: Icons.format_italic,
                          tooltip: l10n.notesToolbarItalic,
                          onPressed: () => _wrapSelection('*', '*'),
                        ),
                        _ToolbarBtn(
                          icon: Icons.title,
                          tooltip: l10n.notesToolbarH2,
                          onPressed: () => _prefixLine('## '),
                        ),
                        _ToolbarBtn(
                          icon: Icons.format_list_bulleted,
                          tooltip: l10n.notesToolbarList,
                          onPressed: () => _prefixLine('- '),
                        ),
                        _ToolbarBtn(
                          icon: Icons.check_box_outlined,
                          tooltip: l10n.notesToolbarTodo,
                          onPressed: () => _prefixLine('- [ ] '),
                        ),
                        _ToolbarBtn(
                          icon: Icons.format_quote,
                          tooltip: l10n.caseLogToolbarQuote,
                          onPressed: () => _prefixLine('> '),
                        ),
                        _ToolbarBtn(
                          icon: Icons.link,
                          tooltip: l10n.notesToolbarLink,
                          onPressed: () => _wrapSelection('[', '](https://)'),
                        ),
                      ],
                    ),
                  ),
                ),
              if (_preview)
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: widget.controller.text.trim().isEmpty
                      ? Text(
                          widget.hint,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                            fontStyle: FontStyle.italic,
                          ),
                        )
                      : MarkdownView(
                          data: widget.controller.text,
                          accentColor: widget.accentColor,
                          onCheckboxToggled: (updated) {
                            widget.controller.text = updated;
                            setState(() {});
                          },
                        ),
                )
              else
                Semantics(
                  container: true,
                  explicitChildNodes: true,
                  child: RepaintBoundary(
                    child: TextField(
                      controller: widget.controller,
                      minLines: widget.minLines,
                      maxLines: null,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        hintText: widget.hint,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(12),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ToolbarBtn extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;

  const _ToolbarBtn({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: IconButton(
        constraints: const BoxConstraints(minWidth: 36, minHeight: 36),
        padding: EdgeInsets.zero,
        icon: Icon(icon, size: 19),
        onPressed: onPressed,
      ),
    );
  }
}
