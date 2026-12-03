import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/providers/app_state.dart';
import 'package:tool_lab/services/sync_service.dart';

/// Shared gate for tool-initiated cloud syncs (manual buttons and auto-sync).
/// Guarantees global sync, server URL, and the per-tool switch are all enabled
/// before any tool contacts the backend.
class ToolSyncHelper {
  ToolSyncHelper._();

  /// Returns the localized reason [toolId] cannot sync right now, or `null`
  /// when global sync is on, a server URL is configured, and the tool is enabled.
  static String? blockedReason(
    AppState appState,
    String toolId,
    AppLocalizations l10n,
  ) {
    if (!appState.syncEnabled) return l10n.coreSyncDisabled;
    if (appState.syncServerUrl.trim().isEmpty) {
      return l10n.coreSyncFailedNoUrl;
    }
    if (!appState.isToolSyncEnabled(toolId)) {
      return l10n.coreSyncToolDisabled;
    }
    return null;
  }

  /// Checks whether [toolId] may sync; when blocked, shows a SnackBar (or calls
  /// [onBlocked]) and returns `false`.
  static bool ensureCanSync(
    BuildContext context,
    String toolId, {
    void Function(String message)? onBlocked,
  }) {
    final appState = context.read<AppState?>();
    if (appState == null) return true;
    final l10n = AppLocalizations.of(context);
    final reason = blockedReason(appState, toolId, l10n);
    if (reason == null) return true;
    if (onBlocked != null) {
      onBlocked(reason);
    } else {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(reason)));
    }
    return false;
  }

  /// Runs [delegate] sync through [AppState.syncWithBackend] only when
  /// [ensureCanSync] passes; returns `null` when blocked or skipped.
  static Future<Map<String, int>?> syncTool(
    BuildContext context,
    SyncDelegate delegate, {
    void Function(String message)? onBlocked,
  }) async {
    if (!ensureCanSync(context, delegate.toolId, onBlocked: onBlocked)) {
      return null;
    }
    return context.read<AppState>().syncWithBackend([delegate]);
  }
}
