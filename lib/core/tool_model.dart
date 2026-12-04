import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/single_child_widget.dart';

import 'shared_file.dart';
export 'shared_file.dart';
import 'background_task.dart';
import '../services/sync_service.dart';
import '../l10n/app_localizations.dart';

/// Resolves a localized string from the active [AppLocalizations].
/// Lives in `config.dart` per-tool so localization stays self-contained —
/// takes [AppLocalizations], never a `BuildContext`.
typedef ToolL10nResolver = String Function(AppLocalizations l10n);

class ShareTargetConfig {
  final List<String> accept;

  const ShareTargetConfig({required this.accept});
}

/// Ids of the two pseudo-tools the chooser synthesises for OS handoff. They
/// have no `config.dart` to own their id, so it lives here.
class SystemToolIds {
  SystemToolIds._();

  static const String openDefault = 'system-default';
  static const String share = 'system-share';

  static bool isSystem(String id) => id == openDefault || id == share;
}

class ToolModel {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final String route;
  final Color accentColor;
  final String sectionId;
  final ShareTargetConfig? shareTarget;
  final List<String> fileExtensions;
  final Widget Function(SharedData? sharedData) createPage;
  final SyncDelegate Function()? syncDelegateFactory;
  final List<SingleChildWidget> Function()? stateProviders;

  /// An app-wide overlay the tool contributes above the Navigator (a mini
  /// player, a recording indicator). Collected in `app.dart` from
  /// `ToolRegistry.all`, so the shell never imports a tool itself. It is built
  /// outside any Overlay — no tooltips, no dialogs — and navigates through the
  /// passed [GoRouter] instead of a context lookup. Keep it cheap: it is built
  /// on every frame the shell rebuilds, even when the tool was never opened.
  final Widget Function(GoRouter router)? overlayBuilder;

  /// Work the tool wants run on a schedule while the app is closed. Collected by
  /// `BackgroundTaskService`, which owns the scheduling and the execution.
  final List<BackgroundTask> Function()? backgroundTasks;

  /// Runs when the last open route of the tool leaves the stack, to let go of
  /// what only the open tool needs (`context.read<MyState>().release()`).
  /// [context] sits above every route; the state decides what is safe to drop
  /// while background work is still running.
  final void Function(BuildContext context)? onClose;

  /// Optional localized overrides. When set, [localizedName] /
  /// [localizedDescription] use them; otherwise the raw [name] /
  /// [description] are returned. Declared inline in each tool's `config.dart`.
  final ToolL10nResolver? nameL10n;
  final ToolL10nResolver? descriptionL10n;

  final bool androidProcessIsolated;

  /// Takes shared files as `content://` URIs ([SharedFile.contentUri])
  /// without a local copy.
  final bool acceptsContentUris;

  /// Reads the shared file only through its [SharedFile.path] (never writes
  /// to it, takes the name from [SharedFile.name]), so an Android descriptor
  /// path (`/proc/self/fd/N`) can stand in for a copy.
  final bool readsDescriptorPaths;

  ToolModel({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.route,
    required this.accentColor,
    required this.sectionId,
    this.shareTarget,
    this.fileExtensions = const [],
    this.syncDelegateFactory,
    this.stateProviders,
    this.overlayBuilder,
    this.backgroundTasks,
    this.onClose,
    this.nameL10n,
    this.descriptionL10n,
    this.androidProcessIsolated = false,
    this.acceptsContentUris = false,
    this.readsDescriptorPaths = false,
    Widget Function(SharedData? sharedData)? createPage,
  }) : createPage = createPage ?? ((_) => const SizedBox.shrink());

  String localizedName(AppLocalizations l10n) => nameL10n?.call(l10n) ?? name;

  String localizedDescription(AppLocalizations l10n) =>
      descriptionL10n?.call(l10n) ?? description;
}

class ToolSection {
  final String id;
  final String title;
  final IconData icon;
  final String? description;
  final ToolL10nResolver? titleL10n;

  const ToolSection({
    required this.id,
    required this.title,
    required this.icon,
    this.description,
    this.titleL10n,
  });

  String localizedTitle(AppLocalizations l10n) =>
      titleL10n?.call(l10n) ?? title;
}
