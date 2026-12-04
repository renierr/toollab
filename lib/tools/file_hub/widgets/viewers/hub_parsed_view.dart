import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/helpers/debug_log.dart';
import 'package:tool_lab/l10n/app_localizations.dart';

import 'hub_viewer_message.dart';

/// Reads [path] and runs [parse] off the UI isolate. [parse] must be a
/// top-level or static function.
class HubParsedView<T> extends StatefulWidget {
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
  late final Future<T> _future = _load();

  Future<T> _load() {
    final path = widget.path;
    final parse = widget.parse;
    return Isolate.run(() async => parse(await File(path).readAsBytes()));
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          errorLog(
            '[FileHub] Failed to read ${widget.path}: ${snapshot.error}',
          );
          return HubViewerMessage(
            icon: Icons.error_outline,
            message: AppLocalizations.of(
              context,
            ).fileHubParseFailed('${snapshot.error}'),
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
