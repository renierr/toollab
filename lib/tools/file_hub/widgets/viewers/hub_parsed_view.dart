import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/helpers/debug_log.dart';
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';

import 'hub_viewer_message.dart';

/// Reads [path] and runs [parse] off the UI isolate. [parse] must be a
/// top-level or static function.
class HubParsedView<T> extends StatefulWidget {
  /// These viewers hold the whole file and its parsed form in memory.
  static const int maxBytes = 64 * 1024 * 1024;

  final String path;
  final T Function(Uint8List bytes) parse;
  final Widget Function(BuildContext context, T value) builder;

  const HubParsedView({
    super.key,
    required this.path,
    required this.parse,
    required this.builder,
  });

  @override
  State<HubParsedView<T>> createState() => _HubParsedViewState<T>();
}

class _HubParsedViewState<T> extends State<HubParsedView<T>> {
  late final Future<T> _future = _load(widget.path, widget.parse);

  // Static, so the isolate closure does not capture this State and its tree.
  static Future<T> _load<T>(String path, T Function(Uint8List) parse) async {
    final size = await File(path).length();
    if (size > HubParsedView.maxBytes) throw HubFileTooLarge(size);
    return Isolate.run(() async => parse(await File(path).readAsBytes()));
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snapshot) {
        final l10n = AppLocalizations.of(context);
        final error = snapshot.error;
        if (error is HubFileTooLarge) {
          return HubViewerMessage(
            icon: Icons.data_usage,
            message: l10n.fileHubTooLarge(FormatHelper.fileSize(error.size)),
          );
        }
        if (error != null) {
          errorLog('[FileHub] Failed to read ${widget.path}: $error');
          return HubViewerMessage(
            icon: Icons.error_outline,
            message: l10n.fileHubParseFailed('$error'),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        return widget.builder(context, snapshot.data as T);
      },
    );
  }
}

class HubFileTooLarge implements Exception {
  final int size;

  const HubFileTooLarge(this.size);
}
