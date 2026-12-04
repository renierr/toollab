import 'dart:math' as math;
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/widgets/metric_tile.dart';
import 'package:tool_lab/widgets/readable_width.dart';
import 'package:tool_lab/widgets/sparkline.dart';

import '../../formats/gpx_parser.dart';
import 'hub_parsed_view.dart';
import 'hub_viewer_message.dart';

GpxDocument _parse(Uint8List bytes) => GpxParser.parse(bytes);

class HubTrackViewer extends StatelessWidget {
  final String path;

  const HubTrackViewer({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return HubParsedView<GpxDocument>(
      path: path,
      parse: _parse,
      builder: (context, doc) {
        if (doc.tracks.isEmpty && doc.waypoints.isEmpty) {
          return HubViewerMessage(
            icon: Icons.wrong_location_outlined,
            message: l10n.fileHubTrackEmpty,
          );
        }
        return ReadableScrollPadding(
          padding: const EdgeInsets.all(12),
          builder: (context, padding) => ListView(
            padding: padding,
            children: [
              if (doc.name.isNotEmpty || doc.creator.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
                  child: Text(
                    [
                      doc.name,
                      doc.creator,
                    ].where((s) => s.isNotEmpty).join(' · '),
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
              if (doc.allPoints.length > 1)
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: CustomPaint(
                      painter: _TrackShapePainter(
                        tracks: doc.tracks,
                        waypoints: doc.waypoints,
                        color: AppTheme.accentBlue,
                        markerColor: AppTheme.accentRed,
                      ),
                    ),
                  ),
                ),
              for (final track in doc.tracks) _TrackStats(track: track),
              if (doc.waypoints.isNotEmpty) ...[
                const SizedBox(height: 8),
                for (final w in doc.waypoints)
                  ListTile(
                    dense: true,
                    leading: const Icon(Icons.place_outlined),
                    title: Text(w.name.isEmpty ? '—' : w.name),
                    subtitle: Text(
                      '${w.point.lat.toStringAsFixed(5)}, '
                      '${w.point.lon.toStringAsFixed(5)}',
                    ),
                  ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _TrackStats extends StatelessWidget {
  final GpxTrack track;

  const _TrackStats({required this.track});

  static String _duration(Duration d) {
    final h = d.inHours;
    final m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return h > 0 ? '$h:$m:$s' : '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final km = track.distanceMeters / 1000;
    final duration = track.duration;
    final (gain, loss) = track.elevationChange;
    final elevations = track.points.map((p) => p.elevation).toList();
    final hasElevation = elevations.whereType<double>().length > 1;
    final start = track.points.first.time;

    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          Text(
            [
              if (track.name.isNotEmpty) track.name,
              if (start != null) FormatHelper.dateTime(start.toLocal()),
            ].join(' · '),
            style: theme.textTheme.titleSmall,
          ),
          MetricGrid(
            children: [
              MetricTile(
                label: l10n.fileHubTrackDistance,
                value: km.toStringAsFixed(2),
                unit: 'km',
                icon: Icons.straighten,
                color: AppTheme.accentBlue,
                compact: true,
              ),
              if (duration != null)
                MetricTile(
                  label: l10n.fileHubTrackDuration,
                  value: _duration(duration),
                  icon: Icons.timer_outlined,
                  color: AppTheme.accentTeal,
                  compact: true,
                ),
              if (duration != null && duration.inSeconds > 0)
                MetricTile(
                  label: l10n.fileHubTrackSpeed,
                  value: (km / (duration.inSeconds / 3600)).toStringAsFixed(1),
                  unit: 'km/h',
                  icon: Icons.speed,
                  color: AppTheme.accentPurple,
                  compact: true,
                ),
              if (hasElevation)
                MetricTile(
                  label: l10n.fileHubTrackElevation,
                  value: '↑${gain.round()} ↓${loss.round()}',
                  unit: 'm',
                  icon: Icons.terrain_outlined,
                  color: AppTheme.accentGreen,
                  compact: true,
                ),
              MetricTile(
                label: l10n.fileHubTrackPoints,
                value: '${track.points.length}',
                icon: Icons.scatter_plot_outlined,
                color: AppTheme.accentAmber,
                compact: true,
              ),
            ],
          ),
          if (hasElevation)
            SizedBox(
              height: 72,
              child: Sparkline(values: elevations, color: AppTheme.accentGreen),
            ),
        ],
      ),
    );
  }
}

/// The track outline without map tiles: equirectangular, scaled by latitude.
class _TrackShapePainter extends CustomPainter {
  final List<GpxTrack> tracks;
  final List<GpxWaypoint> waypoints;
  final Color color;
  final Color markerColor;

  _TrackShapePainter({
    required this.tracks,
    required this.waypoints,
    required this.color,
    required this.markerColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final points = [
      for (final t in tracks) ...t.points,
      for (final w in waypoints) w.point,
    ];
    if (points.isEmpty) return;
    var minLat = points.first.lat, maxLat = minLat;
    var minLon = points.first.lon, maxLon = minLon;
    for (final p in points) {
      minLat = math.min(minLat, p.lat);
      maxLat = math.max(maxLat, p.lat);
      minLon = math.min(minLon, p.lon);
      maxLon = math.max(maxLon, p.lon);
    }
    final lonScale = math.cos((minLat + maxLat) / 2 * math.pi / 180);
    final spanX = math.max((maxLon - minLon) * lonScale, 1e-9);
    final spanY = math.max(maxLat - minLat, 1e-9);
    const pad = 16.0;
    final scale = math.min(
      (size.width - 2 * pad) / spanX,
      (size.height - 2 * pad) / spanY,
    );
    final offsetX = (size.width - spanX * scale) / 2;
    final offsetY = (size.height - spanY * scale) / 2;
    Offset project(GpxPoint p) => Offset(
      offsetX + (p.lon - minLon) * lonScale * scale,
      offsetY + (maxLat - p.lat) * scale,
    );

    final line = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    for (final track in tracks) {
      if (track.points.length < 2) continue;
      final path = Path()
        ..moveTo(
          project(track.points.first).dx,
          project(track.points.first).dy,
        );
      for (final p in track.points.skip(1)) {
        final o = project(p);
        path.lineTo(o.dx, o.dy);
      }
      canvas.drawPath(path, line);
      canvas.drawCircle(
        project(track.points.first),
        5,
        Paint()..color = AppTheme.accentGreen,
      );
      canvas.drawCircle(
        project(track.points.last),
        5,
        Paint()..color = markerColor,
      );
    }
    final marker = Paint()..color = markerColor;
    for (final w in waypoints) {
      canvas.drawCircle(project(w.point), 4, marker);
    }
  }

  @override
  bool shouldRepaint(_TrackShapePainter old) =>
      old.tracks != tracks || old.waypoints != waypoints || old.color != color;
}
