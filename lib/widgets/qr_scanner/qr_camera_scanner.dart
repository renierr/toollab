import 'dart:async';

import 'package:flutter_zxing/flutter_zxing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/core/tool_page_state.dart';

import 'qr_scan_line_overlay.dart';

/// Live camera QR scanner (Android only — desktop has no camera streaming).
/// Wraps flutter_zxing's [BarcodeScanner] with an animated viewfinder and
/// reports the first valid decode once via [onDetected].
class QrCameraScanner extends StatefulWidget {
  final Color accentColor;
  final ValueChanged<String> onDetected;

  const QrCameraScanner({
    super.key,
    required this.accentColor,
    required this.onDetected,
  });

  @override
  State<QrCameraScanner> createState() => _QrCameraScannerState();
}

class _QrCameraScannerState extends State<QrCameraScanner> with DisposeCleanup {
  late final ScannerController _controller;
  bool _handled = false;

  @override
  void initState() {
    super.initState();
    _controller = ScannerController(
      options: const ReaderOptions(),
      scanWindow: const ScanWindow.centered(width: 0.8),
      resolution: CameraResolution.fullHd,
    );
    onDispose(_controller.dispose);
  }

  void _onDetect(BarcodeCapture capture) {
    if (_handled) return;
    final barcode = capture.barcode;
    if (barcode.isValid && barcode.text.isNotEmpty) {
      _handled = true;
      widget.onDetected(barcode.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        BarcodeScanner(
          controller: _controller,
          onDetect: _onDetect,
          overlayBuilder: (_, _) => const SizedBox.shrink(),
          placeholderBuilder: (_) =>
              const Center(child: CircularProgressIndicator()),
        ),
        QrScanLineOverlay(accentColor: widget.accentColor),
        Positioned(
          top: 12,
          right: 12,
          child: _ScannerControls(controller: _controller),
        ),
      ],
    );
  }
}

class _ScannerControls extends StatelessWidget {
  final ScannerController controller;

  const _ScannerControls({required this.controller});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ScannerState>(
      valueListenable: controller,
      builder: (context, state, _) {
        final hasTorch = state.torch != TorchState.unavailable;
        if (!hasTorch && !state.canSwitchCamera) {
          return const SizedBox.shrink();
        }
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (hasTorch)
              IconButton.filledTonal(
                onPressed: () => unawaited(controller.toggleTorch()),
                icon: Icon(
                  state.torch == TorchState.on
                      ? Icons.flash_on
                      : Icons.flash_off,
                ),
              ),
            if (hasTorch && state.canSwitchCamera) const SizedBox(width: 8),
            if (state.canSwitchCamera)
              IconButton.filledTonal(
                onPressed: () => unawaited(controller.switchCamera()),
                icon: const Icon(Icons.cameraswitch_outlined),
              ),
          ],
        );
      },
    );
  }
}
