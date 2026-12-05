import 'dart:async';

import 'package:flutter/widgets.dart';

/// Smoothly advances a [ScrollPosition] by keyboard steps, chaining repeated
/// presses from the pending target instead of jumping or fighting key repeat.
class SmoothScrollTarget {
  ScrollPosition? _position;
  double? _target;
  int _generation = 0;

  void reset() {
    _position = null;
    _target = null;
    _generation++;
  }

  bool scrollBy(
    ScrollPosition position,
    double delta, {
    Duration duration = const Duration(milliseconds: 160),
    Curve curve = Curves.easeOutCubic,
    double? maxLead,
  }) {
    if (!position.hasContentDimensions || position.maxScrollExtent <= 0) {
      return false;
    }
    final activeTarget = identical(_position, position) ? _target : null;
    var from = activeTarget ?? position.pixels;
    final leadCap = maxLead ?? (delta.abs() * 2.5);
    if ((from - position.pixels).abs() > leadCap) {
      from = position.pixels + delta.sign * leadCap;
    }
    final target = (from + delta).clamp(
      position.minScrollExtent,
      position.maxScrollExtent,
    );
    if ((target - position.pixels).abs() < 0.5) {
      reset();
      return false;
    }
    _position = position;
    _target = target;
    final gen = ++_generation;
    unawaited(
      position.animateTo(target, duration: duration, curve: curve).whenComplete(
        () {
          if (_generation == gen) {
            _position = null;
            _target = null;
          }
        },
      ),
    );
    return true;
  }
}
