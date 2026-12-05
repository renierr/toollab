import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/helpers/smooth_scroll.dart';
import 'package:tool_lab/services/foreground_runtime_service.dart';

/// Lightweight non-TV root scope: routes hardware media keys and smoothly
/// scrolls the active vertical [Scrollable] on unhandled arrow/page keys,
/// without TV focus rings, directional MediaQuery overrides, or scroll-frame
/// listeners.
class DesktopNavigationScope extends StatefulWidget {
  final Widget child;

  const DesktopNavigationScope({super.key, required this.child});

  @override
  State<DesktopNavigationScope> createState() => _DesktopNavigationScopeState();
}

class _DesktopNavigationScopeState extends State<DesktopNavigationScope> {
  static const Map<ShortcutActivator, Intent> _shortcuts = {
    SingleActivator(LogicalKeyboardKey.arrowUp): _DesktopScrollIntent(-1),
    SingleActivator(LogicalKeyboardKey.arrowDown): _DesktopScrollIntent(1),
    SingleActivator(LogicalKeyboardKey.pageUp): _DesktopScrollIntent(
      -1,
      page: true,
    ),
    SingleActivator(LogicalKeyboardKey.pageDown): _DesktopScrollIntent(
      1,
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
  late final _DesktopScrollAction _scrollAction = _DesktopScrollAction(
    scopeContext: () => context,
    smoothScroll: _smoothScroll,
  );
  final _DesktopMediaAction _mediaAction = _DesktopMediaAction();

  @override
  void dispose() {
    _smoothScroll.reset();
    _scrollAction.clearCache();
    super.dispose();
  }

  void _onPointerDown(PointerDownEvent event) {
    _smoothScroll.reset();
    _scrollAction.clearCache();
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
          _DesktopScrollIntent: _scrollAction,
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

class _DesktopScrollIntent extends Intent {
  final int direction;
  final bool page;

  const _DesktopScrollIntent(this.direction, {this.page = false});
}

class _DesktopScrollAction extends Action<_DesktopScrollIntent> {
  final BuildContext Function() scopeContext;
  final SmoothScrollTarget smoothScroll;
  FocusNode? _cachedPrimary;
  ScrollableState? _cachedScrollable;

  _DesktopScrollAction({
    required this.scopeContext,
    required this.smoothScroll,
  });

  void clearCache() {
    _cachedPrimary = null;
    _cachedScrollable = null;
  }

  @override
  bool isEnabled(_DesktopScrollIntent intent) {
    final primary = FocusManager.instance.primaryFocus;
    final ctx = primary?.context;
    if (ctx == null || !ctx.mounted) return true;
    return ctx.findAncestorStateOfType<EditableTextState>() == null &&
        ctx.findAncestorWidgetOfExactType<Slider>() == null;
  }

  @override
  void invoke(_DesktopScrollIntent intent) {
    final primary = FocusManager.instance.primaryFocus;
    final scrollable = _resolveVerticalScrollable(primary, scopeContext());
    if (scrollable == null) return;
    final position = scrollable.position;
    final step = intent.page
        ? (position.viewportDimension * 0.85).clamp(200.0, 1200.0)
        : (position.viewportDimension * 0.16).clamp(100.0, 220.0);
    smoothScroll.scrollBy(
      position,
      intent.direction * step,
      duration: intent.page
          ? const Duration(milliseconds: 220)
          : const Duration(milliseconds: 160),
    );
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
