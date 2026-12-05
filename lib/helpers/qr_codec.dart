import 'dart:io';
import 'package:tool_lab/helpers/debug_log.dart';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_zxing/flutter_zxing.dart';
import 'package:google_mlkit_barcode_scanning/google_mlkit_barcode_scanning.dart'
    as mlkit;
import 'package:image/image.dart' as img;

/// Thin wrapper around flutter_zxing so the UI never touches the FFI types
/// directly. Works on every supported platform (encode + image decode are pure
/// native calls; only the live camera widget is mobile-only).
class QrCodec {
  QrCodec._();

  /// Encodes [content] as a QR code and returns crisp PNG bytes of side [size].
  /// Throws if the content cannot be encoded (e.g. too long for the format).
  static Future<Uint8List> encodePng(
    String content, {
    int size = 512,
    ErrorCorrection errorCorrection = ErrorCorrection.medium,
  }) async {
    final qr = await BarcodeWriter(
      BarcodeFormat.qrCode,
      errorCorrection: errorCorrection,
    ).toImage(content, size: size);

    final image = img.Image.fromBytes(
      width: qr.width,
      height: qr.height,
      bytes: qr.pixels.buffer,
      numChannels: 1,
    );
    return Uint8List.fromList(img.encodePng(image));
  }

  /// Decodes the first QR/barcode found in the image at [path].
  /// Returns the decoded text, bounding box, and size, or null when nothing is detected.
  static Future<QrDecodeResult?> decodeImageFile(String path) async {
    try {
      final bytes = await File(path).readAsBytes();
      final barcode = await const BarcodeReader().read(bytes);
      if (barcode != null && barcode.isValid && barcode.text.isNotEmpty) {
        Size? size;
        try {
          final codec = await ui.instantiateImageCodec(bytes);
          final frameInfo = await codec.getNextFrame();
          size = Size(
            frameInfo.image.width.toDouble(),
            frameInfo.image.height.toDouble(),
          );
        } catch (e) {
          errorLog('[QrCodec] Failed to get image size: $e');
        }

        return QrDecodeResult(
          text: barcode.text,
          rect: barcode.position.bounds,
          size: size,
        );
      }
    } catch (e) {
      errorLog('[QrCodec] decode failed: $e');
    }
    return null;
  }

  /// Decodes the first QR/barcode found in the image at [path] using ML Kit.
  static Future<QrDecodeResult?> decodeImageFileMlKit(String path) async {
    try {
      final inputImage = mlkit.InputImage.fromFilePath(path);
      final scanner = mlkit.BarcodeScanner(formats: [mlkit.BarcodeFormat.all]);
      try {
        final barcodes = await scanner.processImage(inputImage);
        for (final barcode in barcodes) {
          final rawValue = barcode.rawValue;
          if (rawValue != null && rawValue.isNotEmpty) {
            Size? size;
            try {
              final bytes = await File(path).readAsBytes();
              final codec = await ui.instantiateImageCodec(bytes);
              final frameInfo = await codec.getNextFrame();
              size = Size(
                frameInfo.image.width.toDouble(),
                frameInfo.image.height.toDouble(),
              );
            } catch (e) {
              errorLog('[QrCodec] Failed to get image size: $e');
            }

            return QrDecodeResult(
              text: rawValue,
              rect: barcode.boundingBox,
              size: size,
            );
          }
        }
      } finally {
        await scanner.close();
      }
    } catch (e) {
      errorLog('[QrCodec] ML Kit decode failed: $e');
    }
    return null;
  }
}

class QrDecodeResult {
  final String text;
  final Rect? rect;
  final Size? size;

  const QrDecodeResult({required this.text, this.rect, this.size});
}
