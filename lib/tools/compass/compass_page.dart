import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/widgets/status_badge.dart';
import 'package:tool_lab/widgets/tool_layout.dart';
import 'package:tool_lab/widgets/responsive_orientation_layout.dart';

import 'config.dart';
import 'compass_state.dart';
import 'widgets/compass_dial.dart';
import 'widgets/compass_info_dialog.dart';
import 'widgets/compass_level_indicator.dart';
import 'widgets/interference_panel.dart';

class CompassPage extends StatefulWidget {
  const CompassPage({super.key});

  @override
  State<CompassPage> createState() => _CompassPageState();
}

class _CompassPageState extends State<CompassPage> with DisposeCleanup {
  @override
  void initState() {
    super.initState();
    context.read<CompassState>().start();
  }

  @override
  Widget build(BuildContext context) => const _CompassView();
}

class _CompassView extends StatelessWidget {
  const _CompassView();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<CompassState>();
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return ToolLayout(
      title: CompassTool.config.localizedName(l10n),
      fullscreen: false,
      actions: [
        if (state.isHardwareSupported)
          IconButton(
            icon: Icon(
              state.useSimulation
                  ? Icons.sensors_off_outlined
                  : Icons.sensors_outlined,
            ),
            tooltip: state.useSimulation
                ? l10n.compassActivateSensors
                : l10n.compassActivateSimulation,
            onPressed: () {
              state.toggleSimulation(!state.useSimulation);
            },
          ),
        IconButton(
          icon: const Icon(Icons.info_outline),
          tooltip: l10n.compassInfoTooltip,
          onPressed: () => CompassInfoDialog.show(context),
        ),
      ],
      child: ResponsiveOrientationLayout(
        portrait: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            children: [
              const SizedBox(height: 16),
              _CompassReadout(state: state, l10n: l10n),
              const SizedBox(height: 8),
              _CompassDial(state: state),
              const CompassLevelIndicator(),
              if (state.useSimulation) ...[
                const SizedBox(height: 8),
                Text(
                  l10n.compassSwipeHint,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: InterferencePanel(),
              ),
            ],
          ),
        ),
        landscape: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              flex: 5,
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _CompassReadout(state: state, l10n: l10n),
                      const SizedBox(height: 8),
                      SizedBox(height: 250, child: _CompassDial(state: state)),
                      const SizedBox(height: 8),
                      const CompassLevelIndicator(),
                      if (state.useSimulation)
                        Text(
                          l10n.compassSwipeHint,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            VerticalDivider(
              width: 1,
              thickness: 1,
              color: theme.colorScheme.outlineVariant,
            ),
            const Expanded(
              flex: 6,
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(16),
                  child: InterferencePanel(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CompassDial extends StatelessWidget {
  final CompassState state;

  const _CompassDial({required this.state});

  @override
  Widget build(BuildContext context) {
    Widget dial = CompassDial(
      heading: state.heading,
      pitch: state.pitch,
      roll: state.roll,
    );

    if (state.useSimulation) {
      dial = GestureDetector(
        behavior: HitTestBehavior.translucent,
        onHorizontalDragUpdate: (details) {
          final double delta = details.primaryDelta ?? 0.0;
          state.adjustSimulatedHeading(-delta * 0.4);
        },
        child: dial,
      );
    }

    return dial;
  }
}

class _CompassReadout extends StatelessWidget {
  final CompassState state;
  final AppLocalizations l10n;

  const _CompassReadout({required this.state, required this.l10n});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final heading = state.heading;
    final direction = _getCardinalDirection(heading, l10n);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              '${heading.toStringAsFixed(0)}°',
              style: theme.textTheme.displayMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.onSurface,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              direction,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppTheme.accentRed,
              ),
            ),
          ],
        ),
        if (state.useSimulation) ...[
          const SizedBox(height: 4),
          StatusBadge(
            label: state.isHardwareSupported
                ? l10n.compassSimulation
                : l10n.compassSimulatedDemo,
            color: AppTheme.accentAmber,
            icon: Icons.science_outlined,
          ),
        ],
      ],
    );
  }

  String _getCardinalDirection(double degrees, AppLocalizations l10n) {
    final double d = (degrees + 22.5) % 360;
    final int index = (d / 45).floor();

    switch (index) {
      case 0:
        return 'N';
      case 1:
        return 'NE';
      case 2:
        return 'E';
      case 3:
        return 'SE';
      case 4:
        return 'S';
      case 5:
        return 'SW';
      case 6:
        return 'W';
      case 7:
        return 'NW';
      default:
        return 'N';
    }
  }
}
