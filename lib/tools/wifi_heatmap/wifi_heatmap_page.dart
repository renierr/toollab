import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:wifi_scan/wifi_scan.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/widgets/tool_layout.dart';
import 'package:tool_lab/core/tool_page_state.dart';

import 'config.dart';
import 'wifi_heatmap_state.dart';
import 'widgets/wifi_heatmap_grid.dart';

class WifiHeatmapPage extends StatefulWidget {
  const WifiHeatmapPage({super.key});

  @override
  State<WifiHeatmapPage> createState() => _WifiHeatmapPageState();
}

class _WifiHeatmapPageState extends State<WifiHeatmapPage> with DisposeCleanup {
  @override
  Widget build(BuildContext context) {
    final state = context.watch<WifiHeatmapState>();
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return ToolLayout(
      title: WifiHeatmapTool.config.localizedName(l10n),
      fullscreen: false,
      actions: [
        IconButton(
          icon: const Icon(Icons.wifi_find_outlined),
          tooltip: l10n.wifiHeatmapScan,
          onPressed: state.scanning ? null : state.scan,
        ),
        IconButton(
          icon: Icon(
            state.showHeatmap
                ? Icons.grid_on_outlined
                : Icons.grid_off_outlined,
          ),
          tooltip: l10n.wifiHeatmapToggleHeatmap,
          onPressed: () => state.toggleHeatmap(!state.showHeatmap),
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline),
          tooltip: l10n.wifiHeatmapClearSamples,
          onPressed: state.samples.isEmpty ? null : state.clearSamples,
        ),
      ],
      child: Column(
        children: [
          if (!state.isSupported)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                l10n.wifiHeatmapAndroidOnly,
                style: theme.textTheme.bodyMedium,
              ),
            ),
          if (state.error != null)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(
                state.error!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.accentRed,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: state.selectedSsid,
                    hint: Text(l10n.wifiHeatmapSelectNetwork),
                    items: _buildNetworkItems(state.scanned),
                    onChanged: (v) {
                      if (v != null) state.selectNetwork(v);
                    },
                  ),
                ),
                if (state.scanning)
                  const Padding(
                    padding: EdgeInsets.only(left: 8),
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: WifiHeatmapGrid(
                cols: state.cols,
                rows: state.rows,
                samples: state.samples,
                showHeatmap: state.showHeatmap,
                onTap: state.recordSample,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                _LegendDot(
                  color: AppTheme.accentRed,
                  label: l10n.wifiHeatmapSignalPoor,
                ),
                const SizedBox(width: 8),
                _LegendDot(
                  color: AppTheme.accentAmber,
                  label: l10n.wifiHeatmapSignalFair,
                ),
                const SizedBox(width: 8),
                _LegendDot(
                  color: AppTheme.accentGreen,
                  label: l10n.wifiHeatmapSignalGood,
                ),
                const Spacer(),
                Text(l10n.wifiHeatmapTapCellToSample),
                const SizedBox(width: 12),
                Text(l10n.wifiHeatmapSamples(state.samples.length)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<DropdownMenuItem<String>> _buildNetworkItems(
    List<WiFiAccessPoint> scanned,
  ) {
    final seen = <String>{};
    final list = <DropdownMenuItem<String>>[];
    for (final a in scanned) {
      final ssid = a.ssid;
      final bssid = a.bssid;
      final level = a.level;
      final key = ssid.isNotEmpty ? ssid : bssid;
      if (seen.add(key)) {
        list.add(
          DropdownMenuItem<String>(
            value: key,
            child: Text('$key ($level dBm)'),
          ),
        );
      }
    }
    return list;
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;

  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
