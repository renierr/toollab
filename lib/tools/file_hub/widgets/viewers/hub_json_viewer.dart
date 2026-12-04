import 'dart:convert';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/helpers/clipboard_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';

import 'hub_parsed_view.dart';

Object? _parse(Uint8List bytes) {
  var text = utf8.decode(bytes, allowMalformed: true);
  if (text.startsWith('﻿')) text = text.substring(1);
  return jsonDecode(text);
}

class HubJsonViewer extends StatelessWidget {
  final String path;

  const HubJsonViewer({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    return HubParsedView<Object?>(
      path: path,
      parse: _parse,
      builder: (context, value) => _JsonTree(root: value),
    );
  }
}

class _JsonNode {
  final String path;
  final String? key;
  final Object? value;
  final int depth;

  const _JsonNode(this.path, this.key, this.value, this.depth);

  bool get isContainer => value is Map || value is List;
}

class _JsonTree extends StatefulWidget {
  final Object? root;

  const _JsonTree({required this.root});

  @override
  State<_JsonTree> createState() => _JsonTreeState();
}

class _JsonTreeState extends State<_JsonTree> {
  final Set<String> _expanded = {r'$'};

  List<_JsonNode> _visible() {
    final out = <_JsonNode>[];
    void walk(_JsonNode node) {
      out.add(node);
      if (!node.isContainer || !_expanded.contains(node.path)) return;
      final value = node.value;
      if (value is Map) {
        for (final e in value.entries) {
          walk(
            _JsonNode(
              '${node.path}.${e.key}',
              '${e.key}',
              e.value,
              node.depth + 1,
            ),
          );
        }
      } else if (value is List) {
        for (var i = 0; i < value.length; i++) {
          walk(_JsonNode('${node.path}[$i]', '[$i]', value[i], node.depth + 1));
        }
      }
    }

    walk(_JsonNode(r'$', null, widget.root, 0));
    return out;
  }

  void _expandAll() {
    void walk(String path, Object? value) {
      if (value is Map) {
        _expanded.add(path);
        for (final e in value.entries) {
          walk('$path.${e.key}', e.value);
        }
      } else if (value is List) {
        _expanded.add(path);
        for (var i = 0; i < value.length; i++) {
          walk('$path[$i]', value[i]);
        }
      }
    }

    setState(() => walk(r'$', widget.root));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final nodes = _visible();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 4, 8, 0),
          child: Wrap(
            spacing: 8,
            children: [
              TextButton.icon(
                onPressed: _expandAll,
                icon: const Icon(Icons.unfold_more),
                label: Text(l10n.fileHubJsonExpandAll),
              ),
              TextButton.icon(
                onPressed: () => setState(
                  () => _expanded
                    ..clear()
                    ..add(r'$'),
                ),
                icon: const Icon(Icons.unfold_less),
                label: Text(l10n.fileHubJsonCollapseAll),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: nodes.length,
            itemBuilder: (context, i) => _JsonRow(
              node: nodes[i],
              expanded: _expanded.contains(nodes[i].path),
              onToggle: () => setState(() {
                final path = nodes[i].path;
                if (!_expanded.remove(path)) _expanded.add(path);
              }),
            ),
          ),
        ),
      ],
    );
  }
}

class _JsonRow extends StatelessWidget {
  final _JsonNode node;
  final bool expanded;
  final VoidCallback onToggle;

  const _JsonRow({
    required this.node,
    required this.expanded,
    required this.onToggle,
  });

  (String, Color?) _preview(BuildContext context) {
    final value = node.value;
    return switch (value) {
      Map() => ('{${value.length}}', Theme.of(context).hintColor),
      List() => ('[${value.length}]', Theme.of(context).hintColor),
      String() => ('"$value"', AppTheme.accentGreen),
      num() => ('$value', AppTheme.accentBlue),
      bool() => ('$value', AppTheme.accentPurple),
      _ => ('null', Theme.of(context).hintColor),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final (preview, color) = _preview(context);
    final key = node.key;
    final mono = theme.textTheme.bodySmall?.copyWith(fontFamily: 'monospace');
    return InkWell(
      onTap: node.isContainer ? onToggle : null,
      onLongPress: () => ClipboardHelper.setText(
        node.isContainer
            ? const JsonEncoder.withIndent('  ').convert(node.value)
            : '${node.value}',
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(8.0 + node.depth * 16, 4, 8, 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 20,
              child: node.isContainer
                  ? Icon(
                      expanded ? Icons.expand_more : Icons.chevron_right,
                      size: 18,
                    )
                  : null,
            ),
            if (key != null)
              Text(
                '$key: ',
                style: mono?.copyWith(fontWeight: FontWeight.w600),
              ),
            Expanded(
              child: Text(
                preview,
                maxLines: node.isContainer ? 1 : 4,
                overflow: TextOverflow.ellipsis,
                style: mono?.copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
