import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/helpers/smooth_scroll.dart';
import 'package:tool_lab/services/foreground_runtime_service.dart';
import 'package:tool_lab/widgets/focus_outline.dart';

/// Lightweight non-TV root scope: drives [KeyboardNavigation.active] so
/// [FocusOutline] highlights focused cards/posts during keyboard navigation,
/// routes hardware media keys, moves directional focus or smoothly scrolls on
/// unhandled arrow/page keys, and avoids root scroll listeners or overlays.
class DesktopNavigationScope extends StatefulWidget {
  final Widget child;

  const DesktopNavigationScope({super.key, required this.child});

  @override
  State<DesktopNavigationScope> createState() => _DesktopNavigationScopeState();
}

class _DesktopNavigationScopeState extends State<DesktopNavigationScope> {
  static const Map<ShortcutActivator, Intent> _shortcuts = {
    SingleActivator(LogicalKeyboardKey.arrowUp): _DesktopArrowIntent(
      TraversalDirection.up,
    ),
    SingleActivator(LogicalKeyboardKey.arrowDown): _DesktopArrowIntent(
      TraversalDirection.down,
    ),
    SingleActivator(LogicalKeyboardKey.pageUp): _DesktopArrowIntent(
      TraversalDirection.up,
      page: true,
    ),
    SingleActivator(LogicalKeyboardKey.pageDown): _DesktopArrowIntent(
      TraversalDirection.down,
      page: true,
    ),
    SingleActivator(LogicalKeyboardKey.mediaPlayPause): _DesktopMediaIntent(
      'play_pause',
    ),
    SingleActivator(LogicalKeyboardKey.mediaPlay): _DesktopMediaIntent('play'),
    SingleActivator(LogicalKeyboardKey.mediaPause): _DesktopMediaIntent(
      'pause',
    ),
    SingleActivator(LogicalKeyboardKey.mediaStop): _DesktopMediaIntent('stop'),
    SingleActivator(LogicalKeyboardKey.mediaTrackNext): _DesktopMediaIntent(
      'next',
    ),
    SingleActivator(LogicalKeyboardKey.mediaTrackPrevious): _DesktopMediaIntent(
      'previous',
    ),
  };

  final SmoothScrollTarget _smoothScroll = SmoothScrollTarget();
  late final _DesktopArrowAction _arrowAction = _DesktopArrowAction(
    scopeContext: () => context,
    smoothScroll: _smoothScroll,
  );
  final _DesktopMediaAction _mediaAction = _DesktopMediaAction();

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_handleHardwareKey);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) KeyboardNavigation.active.value = false;
    });
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_handleHardwareKey);
    _smoothScroll.reset();
    _arrowAction.clearCache();
    super.dispose();
  }

  bool _handleHardwareKey(KeyEvent event) {
    if (event is KeyDownEvent && _isNavigationKey(event.logicalKey)) {
      if (event.logicalKey != LogicalKeyboardKey.tab &&
          _isPrimaryFocusEditingText()) {
        return false;
      }
      if (!KeyboardNavigation.active.value) {
        KeyboardNavigation.active.value = true;
      }
    }
    return false;
  }

  static bool _isPrimaryFocusEditingText() {
    final ctx = FocusManager.instance.primaryFocus?.context;
    return ctx != null &&
        ctx.mounted &&
        ctx.findAncestorStateOfType<EditableTextState>() != null;
  }

  static bool _isNavigationKey(LogicalKeyboardKey key) =>
      key == LogicalKeyboardKey.tab ||
      key == LogicalKeyboardKey.arrowUp ||
      key == LogicalKeyboardKey.arrowDown ||
      key == LogicalKeyboardKey.arrowLeft ||
      key == LogicalKeyboardKey.arrowRight ||
      key == LogicalKeyboardKey.pageUp ||
      key == LogicalKeyboardKey.pageDown ||
      key == LogicalKeyboardKey.home ||
      key == LogicalKeyboardKey.end ||
      key == LogicalKeyboardKey.keyJ ||
      key == LogicalKeyboardKey.keyK ||
      key == LogicalKeyboardKey.select;

  void _onPointerDown(PointerDownEvent event) {
    _smoothScroll.reset();
    _arrowAction.clearCache();
    if (KeyboardNavigation.active.value) {
      KeyboardNavigation.active.value = false;
    }
  }

  void _onPointerSignal(PointerSignalEvent event) {
    if (event is PointerScrollEvent) _smoothScroll.reset();
  }

  @override
  Widget build(BuildContext context) {
    return Shortcuts(
      shortcuts: _shortcuts,
      child: Actions(
        actions: <Type, Action<Intent>>{
          _DesktopArrowIntent: _arrowAction,
          _DesktopMediaIntent: _mediaAction,
        },
        child: Listener(
          behavior: HitTestBehavior.translucent,
          onPointerDown: _onPointerDown,
          onPointerSignal: _onPointerSignal,
          child: widget.child,
        ),
      ),
    );
  }
}

class _DesktopMediaIntent extends Intent {
  final String action;

  const _DesktopMediaIntent(this.action);
}

class _DesktopMediaAction extends Action<_DesktopMediaIntent> {
  @override
  bool isEnabled(_DesktopMediaIntent intent) =>
      ForegroundRuntimeService.isActive;

  @override
  void invoke(_DesktopMediaIntent intent) {
    ForegroundRuntimeService.dispatchAction(intent.action, mediaKey: true);
  }
}

class _DesktopArrowIntent extends Intent {
  final TraversalDirection direction;
  final bool page;

  const _DesktopArrowIntent(this.direction, {this.page = false});
}

class _DesktopArrowAction extends Action<_DesktopArrowIntent> {
  static const double _tallEdgeSlack = 24.0;

  final BuildContext Function() scopeContext;
  final SmoothScrollTarget smoothScroll;
  FocusNode? _cachedPrimary;
  ScrollableState? _cachedScrollable;

  _DesktopArrowAction({required this.scopeContext, required this.smoothScroll});

  void clearCache() {
    _cachedPrimary = null;
    _cachedScrollable = null;
  }

  @override
  bool isEnabled(_DesktopArrowIntent intent) {
    final primary = FocusManager.instance.primaryFocus;
    final ctx = primary?.context;
    if (ctx == null || !ctx.mounted) return true;
    return ctx.findAncestorStateOfType<EditableTextState>() == null &&
        ctx.findAncestorWidgetOfExactType<Slider>() == null;
  }

  @override
  void invoke(_DesktopArrowIntent intent) {
    final primary = FocusManager.instance.primaryFocus;
    final direction = intent.direction;
    final deltaSign = direction == TraversalDirection.down ? 1 : -1;

    if (intent.page) {
      _scroll(primary, deltaSign, page: true);
      return;
    }

    // When a real control has focus (e.g. a post/article card), let arrows step
    // to the next focusable control unless the focused item still extends past
    // the viewport edge in the scroll direction.
    if (primary != null &&
        primary is! FocusScopeNode &&
        !primary.skipTraversal &&
        primary.canRequestFocus) {
      final scrollable = _resolveVerticalScrollable(primary, scopeContext());
      if (scrollable != null &&
          _focusedExtendsBeyondViewport(primary, scrollable, direction) &&
          _canScrollInDirection(scrollable, direction)) {
        _scrollPosition(scrollable.position, deltaSign, page: false);
        return;
      }

      if (primary.focusInDirection(direction)) {
        FocusManager.instance.applyFocusChangesIfNeeded();
        final next = FocusManager.instance.primaryFocus;
        if (next != null && !identical(next, primary)) {
          _ensureFocusedVisible(next);
          return;
        }
      }

      if (scrollable != null && _canScrollInDirection(scrollable, direction)) {
        _scrollPosition(scrollable.position, deltaSign, page: false);
      }
      return;
    }

    _scroll(primary, deltaSign, page: false);
  }

  void _scroll(FocusNode? primary, int deltaSign, {required bool page}) {
    final scrollable = _resolveVerticalScrollable(primary, scopeContext());
    if (scrollable == null) return;
    _scrollPosition(scrollable.position, deltaSign, page: page);
  }

  void _scrollPosition(
    ScrollPosition position,
    int deltaSign, {
    required bool page,
  }) {
    final step = page
        ? (position.viewportDimension * 0.85).clamp(200.0, 1200.0)
        : (position.viewportDimension * 0.16).clamp(100.0, 220.0);
    smoothScroll.scrollBy(
      position,
      deltaSign * step,
      duration: page
          ? const Duration(milliseconds: 220)
          : const Duration(milliseconds: 160),
    );
  }

  void _ensureFocusedVisible(FocusNode focused) {
    final focusedContext = focused.context;
    if (focusedContext == null || !focusedContext.mounted) return;
    final scrollable = Scrollable.maybeOf(focusedContext);
    if (scrollable == null || !scrollable.mounted) return;
    final scrollBox = scrollable.context.findRenderObject();
    final targetBox = focusedContext.findRenderObject();
    if (scrollBox is! RenderBox ||
        !scrollBox.attached ||
        !scrollBox.hasSize ||
        targetBox is! RenderBox ||
        !targetBox.attached ||
        !targetBox.hasSize) {
      return;
    }
    final viewportRect = scrollBox.localToGlobal(Offset.zero) & scrollBox.size;
    final targetRect = targetBox.localToGlobal(Offset.zero) & targetBox.size;
    final ScrollPositionAlignmentPolicy policy;
    if (targetRect.top < viewportRect.top) {
      policy = ScrollPositionAlignmentPolicy.keepVisibleAtStart;
    } else if (targetRect.bottom > viewportRect.bottom) {
      policy = ScrollPositionAlignmentPolicy.keepVisibleAtEnd;
    } else {
      return;
    }
    smoothScroll.reset();
    unawaited(
      Scrollable.ensureVisible(
        focusedContext,
        duration: const Duration(milliseconds: 140),
        curve: Curves.easeOutCubic,
        alignmentPolicy: policy,
      ),
    );
  }

  static bool _focusedExtendsBeyondViewport(
    FocusNode primary,
    ScrollableState scrollable,
    TraversalDirection direction,
  ) {
    final primaryContext = primary.context;
    if (primaryContext == null || !primaryContext.mounted) return false;
    final scrollBox = scrollable.context.findRenderObject();
    final targetBox = primaryContext.findRenderObject();
    if (scrollBox is! RenderBox ||
        !scrollBox.attached ||
        !scrollBox.hasSize ||
        targetBox is! RenderBox ||
        !targetBox.attached ||
        !targetBox.hasSize) {
      return false;
    }
    final viewportRect = scrollBox.localToGlobal(Offset.zero) & scrollBox.size;
    final targetRect = targetBox.localToGlobal(Offset.zero) & targetBox.size;
    return switch (direction) {
      TraversalDirection.down =>
        targetRect.bottom > viewportRect.bottom + _tallEdgeSlack,
      TraversalDirection.up =>
        targetRect.top < viewportRect.top - _tallEdgeSlack,
      _ => false,
    };
  }

  ScrollableState? _resolveVerticalScrollable(
    FocusNode? primary,
    BuildContext fallbackContext,
  ) {
    final cached = _cachedScrollable;
    if (identical(_cachedPrimary, primary) &&
        cached != null &&
        _canScroll(cached)) {
      final route = ModalRoute.of(cached.context);
      if (route == null || route.isCurrent) return cached;
    }
    final found = _findVerticalScrollable(primary, fallbackContext);
    _cachedPrimary = primary;
    _cachedScrollable = found;
    return found;
  }

  static ScrollableState? _findVerticalScrollable(
    FocusNode? primary,
    BuildContext fallbackContext,
  ) {
    BuildContext? current = primary?.context;
    while (current != null && current.mounted) {
      final ancestor = Scrollable.maybeOf(current, axis: Axis.vertical);
      if (ancestor == null) break;
      if (_canScroll(ancestor)) return ancestor;
      Element? parent;
      ancestor.context.visitAncestorElements((element) {
        parent = element;
        return false;
      });
      current = parent;
    }

    final searchRoot =
        primary?.nearestScope?.context ??
        primary?.enclosingScope?.context ??
        (fallbackContext.mounted ? fallbackContext : null);
    if (searchRoot == null || !searchRoot.mounted) return null;

    ScrollableState? match;
    void visit(Element element) {
      if (match != null) return;
      final widget = element.widget;
      if (widget is Offstage && widget.offstage) return;
      if (widget is Visibility && !widget.visible) return;
      if (element is StatefulElement) {
        final state = element.state;
        if (state is ScrollableState && _canScroll(state)) {
          final route = ModalRoute.of(state.context);
          if (route == null || route.isCurrent) {
            match = state;
            return;
          }
        }
      }
      element.visitChildren(visit);
    }

    searchRoot.visitChildElements(visit);
    return match;
  }

  static bool _canScrollInDirection(
    ScrollableState scrollable,
    TraversalDirection direction,
  ) {
    if (!_canScroll(scrollable)) return false;
    final position = scrollable.position;
    return switch (direction) {
      TraversalDirection.down =>
        position.pixels < position.maxScrollExtent - 0.5,
      TraversalDirection.up => position.pixels > position.minScrollExtent + 0.5,
      _ => false,
    };
  }

  static bool _canScroll(ScrollableState? state) {
    if (state == null || !state.mounted) return false;
    if (state.axisDirection != AxisDirection.down &&
        state.axisDirection != AxisDirection.up) {
      return false;
    }
    final position = state.position;
    return position.hasContentDimensions && position.maxScrollExtent > 0;
  }
}
