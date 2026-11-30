import 'package:material_ui/material_ui.dart';

import '../depot_format.dart';

class DepotShareEntry {
  final String label;
  final double value;
  final Color color;

  /// Split of [value], listed indented below the entry but not in the bar.
  final List<DepotShareEntry> parts;

  const DepotShareEntry({
    required this.label,
    required this.value,
    required this.color,
    this.parts = const [],
  });
}

/// A stacked bar with a legend row per category, showing money and share.
class DepotShareBreakdown extends StatelessWidget {
  final String title;
  final List<DepotShareEntry> entries;
  final DepotFormat format;
  final String? footnote;

  const DepotShareBreakdown({
    super.key,
    required this.title,
    required this.entries,
    required this.format,
    this.footnote,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = entries.fold<double>(0, (sum, entry) => sum + entry.value);
    if (total <= 0) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleSmall),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: SizedBox(
            height: 14,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final entry in entries)
                  Expanded(
                    flex: (entry.value / total * 1000).round().clamp(1, 1000),
                    child: ColoredBox(color: entry.color),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 4),
        for (final entry in entries) ...[
          _ShareRow(entry: entry, total: total, format: format),
          for (final part in entry.parts)
            _ShareRow(entry: part, total: total, format: format, nested: true),
        ],
        if (footnote case final footnote?)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              footnote,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.hintColor,
              ),
            ),
          ),
      ],
    );
  }
}

class _ShareRow extends StatelessWidget {
  final DepotShareEntry entry;
  final double total;
  final DepotFormat format;
  final bool nested;

  const _ShareRow({
    required this.entry,
    required this.total,
    required this.format,
    this.nested = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hint = theme.textTheme.bodySmall?.copyWith(color: theme.hintColor);
    final dot = nested ? 7.0 : 10.0;
    return Padding(
      padding: EdgeInsets.only(left: nested ? 18 : 0, top: 3, bottom: 3),
      child: Row(
        children: [
          Container(
            width: dot,
            height: dot,
            decoration: BoxDecoration(
              color: entry.color,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: nested ? 7 : 8),
          Expanded(
            child: Text(
              entry.label,
              overflow: TextOverflow.ellipsis,
              style: nested ? hint : null,
            ),
          ),
          Text(
            format.percent(entry.value / total * 100, signed: false),
            style: hint,
          ),
          const SizedBox(width: 12),
          Text(format.money(entry.value), style: nested ? hint : null),
        ],
      ),
    );
  }
}
