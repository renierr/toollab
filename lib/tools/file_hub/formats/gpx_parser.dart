import 'dart:convert';
import 'dart:math' as math;

import 'package:xml/xml.dart';

class GpxPoint {
  final double lat;
  final double lon;
  final double? elevation;
  final DateTime? time;

  const GpxPoint(this.lat, this.lon, this.elevation, this.time);
}

class GpxWaypoint {
  final String name;
  final GpxPoint point;

  const GpxWaypoint(this.name, this.point);
}

class GpxTrack {
  final String name;
  final List<GpxPoint> points;

  const GpxTrack(this.name, this.points);

  double get distanceMeters {
    var total = 0.0;
    for (var i = 1; i < points.length; i++) {
      total += GpxParser.haversine(points[i - 1], points[i]);
    }
    return total;
  }

  /// Gain and loss above a small threshold, so GPS jitter does not add up.
  (double gain, double loss) get elevationChange {
    const threshold = 3.0;
    var gain = 0.0, loss = 0.0;
    double? ref;
    for (final p in points) {
      final e = p.elevation;
      if (e == null) continue;
      if (ref == null) {
        ref = e;
        continue;
      }
      final delta = e - ref;
      if (delta.abs() < threshold) continue;
      if (delta > 0) {
        gain += delta;
      } else {
        loss -= delta;
      }
      ref = e;
    }
    return (gain, loss);
  }

  Duration? get duration {
    final times = points.map((p) => p.time).nonNulls;
    if (times.length < 2) return null;
    return times.last.difference(times.first);
  }
}

class GpxDocument {
  final String name;
  final String creator;
  final List<GpxTrack> tracks;
  final List<GpxWaypoint> waypoints;

  const GpxDocument(this.name, this.creator, this.tracks, this.waypoints);

  List<GpxPoint> get allPoints => [for (final t in tracks) ...t.points];
}

class GpxParser {
  GpxParser._();

  static GpxDocument parse(List<int> bytes) {
    final doc = XmlDocument.parse(utf8.decode(bytes, allowMalformed: true));
    final root = doc.rootElement;
    String childText(XmlElement e, String name) =>
        e.childElements
            .where((c) => c.localName == name)
            .firstOrNull
            ?.innerText
            .trim() ??
        '';

    GpxPoint? point(XmlElement e) {
      final lat = double.tryParse(e.getAttribute('lat') ?? '');
      final lon = double.tryParse(e.getAttribute('lon') ?? '');
      if (lat == null || lon == null) return null;
      return GpxPoint(
        lat,
        lon,
        double.tryParse(childText(e, 'ele')),
        DateTime.tryParse(childText(e, 'time')),
      );
    }

    final tracks = <GpxTrack>[];
    for (final trk in root.childElements.where((e) => e.localName == 'trk')) {
      final pts = trk.descendantElements
          .where((e) => e.localName == 'trkpt')
          .map(point)
          .nonNulls
          .toList();
      tracks.add(GpxTrack(childText(trk, 'name'), pts));
    }
    for (final rte in root.childElements.where((e) => e.localName == 'rte')) {
      final pts = rte.childElements
          .where((e) => e.localName == 'rtept')
          .map(point)
          .nonNulls
          .toList();
      tracks.add(GpxTrack(childText(rte, 'name'), pts));
    }
    final waypoints = <GpxWaypoint>[];
    for (final wpt in root.childElements.where((e) => e.localName == 'wpt')) {
      final p = point(wpt);
      if (p != null) waypoints.add(GpxWaypoint(childText(wpt, 'name'), p));
    }
    final metadata = root.childElements
        .where((e) => e.localName == 'metadata')
        .firstOrNull;
    return GpxDocument(
      metadata == null ? '' : childText(metadata, 'name'),
      root.getAttribute('creator') ?? '',
      tracks.where((t) => t.points.isNotEmpty).toList(),
      waypoints,
    );
  }

  static double haversine(GpxPoint a, GpxPoint b) {
    const r = 6371000.0;
    double rad(double d) => d * math.pi / 180;
    final dLat = rad(b.lat - a.lat);
    final dLon = rad(b.lon - a.lon);
    final h =
        math.pow(math.sin(dLat / 2), 2) +
        math.cos(rad(a.lat)) *
            math.cos(rad(b.lat)) *
            math.pow(math.sin(dLon / 2), 2);
    return 2 * r * math.asin(math.min(1, math.sqrt(h)));
  }
}
