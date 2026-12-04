import 'dart:math' as math;
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/l10n/app_localizations.dart';

import '../../formats/csv_parser.dart';
import 'hub_parsed_view.dart';
import 'hub_viewer_message.dart';

CsvTable _parse(Uint8List bytes) => CsvParser.parse(bytes);

class HubTableViewer extends StatelessWidget {
  final String path;

  const HubTableViewer({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return HubParsedView<CsvTable>(
      path: path,
      parse: _parse,
      builder: (context, table) => table.rows.isEmpty
          ? HubViewerMessage(
              icon: Icons.table_chart_outlined,
              message: l10n.fileHubTableEmpty,
            )
          : _TableView(table: table),
    );
  }
}

class _TableView extends StatefulWidget {
  final CsvTable table;

  const _TableView({required this.table});

  @override
  State<_TableView> createState() => _TableViewState();
}

class _TableViewState extends State<_TableView> {
  bool _header = true;
  late final List<double> _widths = _measure();

  static const double _rowHeight = 36;

  /// Widths from the first rows' text length, clamped to stay scannable.
  List<double> _measure() {
    final cols = widget.table.columnCount;
    final widths = List<double>.filled(cols, 0);
    for (final row in widget.table.rows.take(200)) {
      for (var c = 0; c < row.length; c++) {
        widths[c] = math.max(widths[c], row[c].length * 7.5 + 24);
      }
    }
    return [for (final w in widths) w.clamp(64, 320).toDouble()];
  }

  String _delimiterName(String d) => switch (d) {
    '\t' => 'Tab',
    _ => d,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final rows = widget.table.rows;
    final body = _header ? rows.skip(1).toList() : rows;
    final total = _widths.fold<double>(0, (a, b) => a + b);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 8, 4),
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 12,
            children: [
              Text(
                l10n.fileHubTableSummary(
                  body.length,
                  widget.table.columnCount,
                  _delimiterName(widget.table.delimiter),
                ),
                style: theme.textTheme.bodySmall,
              ),
              FilterChip(
                label: Text(l10n.fileHubTableHeaderRow),
                selected: _header,
                onSelected: (v) => setState(() => _header = v),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: total,
              child: Column(
                children: [
                  if (_header)
                    _TableRow(
                      cells: rows.first,
                      widths: _widths,
                      height: _rowHeight,
                      header: true,
                    ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: body.length,
                      itemExtent: _rowHeight,
                      itemBuilder: (context, i) => _TableRow(
                        cells: body[i],
                        widths: _widths,
                        height: _rowHeight,
                        header: false,
                        striped: i.isOdd,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TableRow extends StatelessWidget {
  final List<String> cells;
  final List<double> widths;
  final double height;
  final bool header;
  final bool striped;

  const _TableRow({
    required this.cells,
    required this.widths,
    required this.height,
    required this.header,
    this.striped = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = header
        ? theme.textTheme.labelLarge
        : theme.textTheme.bodySmall;
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: header
            ? theme.colorScheme.surfaceContainerHigh
            : striped
            ? theme.colorScheme.surfaceContainerLow
            : null,
        border: Border(bottom: BorderSide(color: theme.dividerColor)),
      ),
      child: Row(
        children: [
          for (var c = 0; c < widths.length; c++)
            SizedBox(
              width: widths[c],
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  c < cells.length ? cells[c] : '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
