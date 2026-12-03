import 'dart:async';
import 'dart:convert';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/helpers/debug_log.dart';
import 'package:tool_lab/helpers/external_activity.dart';
import 'package:tool_lab/helpers/file_save_helper.dart';
import 'package:tool_lab/helpers/sync_error_message.dart';
import 'package:tool_lab/helpers/tool_sync_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/providers/app_state.dart';
import 'package:tool_lab/services/sync_service.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/widgets/confirm_action_dialog.dart';
import 'package:tool_lab/widgets/popup_menu_tile.dart';
import 'package:tool_lab/widgets/tool_layout.dart';
import 'package:tool_lab/widgets/tool_lock_gate.dart';
import 'package:tool_lab/widgets/tool_lock_settings_dialog.dart';

import 'config.dart';
import 'totp_account.dart';
import 'totp_auth_state.dart';
import 'totp_backup.dart';
import 'totp_import.dart';
import 'totp_sync_delegate.dart';
import 'widgets/totp_account_form_dialog.dart';
import 'widgets/totp_account_grid.dart';
import 'widgets/totp_add_sheet.dart';
import 'widgets/totp_empty_state.dart';
import 'widgets/totp_export_dialog.dart';
import 'widgets/totp_import_dialog.dart';
import 'widgets/totp_password_change_dialog.dart';
import 'widgets/totp_rotation_pending.dart';
import 'widgets/totp_scan_dialog.dart';
import 'widgets/totp_search_field.dart';

enum _MenuAction { import, export, security }

class TotpAuthPage extends StatefulWidget {
  const TotpAuthPage({super.key});

  @override
  State<TotpAuthPage> createState() => _TotpAuthPageState();
}

class _TotpAuthPageState extends State<TotpAuthPage>
    with DisposeCleanup, WidgetsBindingObserver {
  String _query = '';
  bool _syncing = false;
  bool _wasUnlocked = false;
  DateTime _lastActivity = DateTime.now();
  static const _idleTimeout = Duration(minutes: 5);

  @override
  void initState() {
    super.initState();

    final totpState = context.read<TotpAuthState>()..startTicker();
    void onLockChanged() {
      final unlocked = totpState.lockController.unlocked;
      if (unlocked && !_wasUnlocked) _lastActivity = DateTime.now();
      if (unlocked && !_wasUnlocked && mounted) _autoSync();
      _wasUnlocked = unlocked;
    }

    totpState.lockController.addListener(onLockChanged);
    WidgetsBinding.instance.addObserver(this);
    GestureBinding.instance.pointerRouter.addGlobalRoute(_onPointer);
    HardwareKeyboard.instance.addHandler(_onKey);
    final idleCheck = Timer.periodic(const Duration(seconds: 30), (_) {
      if (DateTime.now().difference(_lastActivity) >= _idleTimeout &&
          !ExternalActivity.active &&
          mounted) {
        _lock();
      }
    });
    onDispose(() {
      idleCheck.cancel();
      HardwareKeyboard.instance.removeHandler(_onKey);
      GestureBinding.instance.pointerRouter.removeGlobalRoute(_onPointer);
      WidgetsBinding.instance.removeObserver(this);
      totpState.lockController.removeListener(onLockChanged);
      totpState.lockController.lock();
    });

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await totpState.ready;
      if (!mounted) return;
      try {
        await totpState.unlockAutomatically();
      } catch (e) {
        errorLog('[TotpAuthPage] Automatic unlock failed: $e');
      }
      if (!mounted) return;
      if (totpState.lockController.unlocked && !_wasUnlocked) onLockChanged();
    });
  }

  Future<void> _autoSync() async {
    final appState = context.read<AppState>();
    final state = context.read<TotpAuthState>();
    if (!appState.syncsTool(TotpAuthTool.config.id)) {
      return;
    }
    try {
      await appState.syncWithBackend([TotpSyncDelegate()]);
      if (mounted) await state.reload();
    } catch (e) {
      errorLog('[TotpAuthPage] Auto-sync on unlock failed: $e');
      if (mounted) {
        if (_isPasswordMismatch(e)) {
          await _offerBackendPassword();
          return;
        }
        final l10n = AppLocalizations.of(context);
        _snack(l10n.totpSyncFailed(syncErrorMessage(e, l10n)), error: true);
      }
    }
  }

  void _lock() {
    final controller = context.read<TotpAuthState>().lockController;
    if (!controller.unlocked) return;
    final pageRoute = ModalRoute.of(context);
    if (pageRoute != null) {
      Navigator.of(context).popUntil((route) => route == pageRoute);
    }
    controller.lock();
  }

  void _onPointer(PointerEvent event) => _lastActivity = DateTime.now();

  bool _onKey(KeyEvent event) {
    _lastActivity = DateTime.now();
    return false;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Desktop minimize only reaches hidden; a picker the page opened itself
    // returns here and must not drop its result.
    if ((state == AppLifecycleState.hidden ||
            state == AppLifecycleState.paused) &&
        !ExternalActivity.active) {
      _lock();
    } else if (state == AppLifecycleState.resumed) {
      context.read<TotpAuthState>().unlockAutomatically().catchError((
        Object e,
      ) {
        errorLog('[TotpAuthPage] Automatic unlock failed: $e');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TotpAuthState>();
    final l10n = AppLocalizations.of(context);
    if (!state.lockController.initialized || !state.lockController.unlocked) {
      return ToolLayout(
        title: TotpAuthTool.config.localizedName(l10n),
        child: ToolLockGate(
          controller: state.lockController,
          setup: state.setupVault,
          unlock: state.unlockVault,
          unlockBiometric: state.unlockBiometric,
          reset: state.resetVault,
        ),
      );
    }
    final filtered = state.search(_query);
    final empty = !state.hasAccounts;

    return ToolLayout(
      title: TotpAuthTool.config.localizedName(l10n),
      actions: [
        if (state.hasSyncPassword && !state.rotationPending)
          IconButton(
            icon: _syncing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sync),
            tooltip: l10n.totpSyncNow,
            onPressed: _syncing ? null : _syncNow,
          ),
        IconButton(
          icon: const Icon(Icons.add),
          tooltip: l10n.totpAddAccount,
          onPressed: _showAddOptions,
        ),
        PopupMenuButton<_MenuAction>(
          tooltip: l10n.totpMoreActions,
          onSelected: (action) {
            switch (action) {
              case _MenuAction.import:
                _openImport();
              case _MenuAction.export:
                _openExport();
              case _MenuAction.security:
                ToolLockSettingsDialog.show(
                  context,
                  state.lockController,
                  onChangePassword: _changePassword,
                );
            }
          },
          itemBuilder: (_) => [
            PopupMenuItem(
              value: _MenuAction.import,
              child: PopupMenuTile(
                dense: true,
                leading: const Icon(Icons.file_upload_outlined),
                title: Text(l10n.totpImportAccounts),
              ),
            ),
            PopupMenuItem(
              value: _MenuAction.export,
              child: PopupMenuTile(
                dense: true,
                leading: const Icon(Icons.file_download_outlined),
                title: Text(l10n.totpExportBackup),
              ),
            ),
            PopupMenuItem(
              value: _MenuAction.security,
              child: PopupMenuTile(
                dense: true,
                leading: const Icon(Icons.key_outlined),
                title: Text(l10n.toolLockSettings),
              ),
            ),
          ],
        ),
      ],
      child: Column(
        children: [
          if (state.rotationPending)
            TotpRotationPending(busy: _syncing, onResume: _resumeRotation),
          if (!empty)
            TotpSearchField(
              onChanged: (query) => setState(() => _query = query),
            ),
          Expanded(
            child: empty
                ? TotpEmptyState(
                    onScan: _openScan,
                    onManual: _addManually,
                    onImport: _openImport,
                  )
                : filtered.isEmpty
                ? _NoResults(query: _query)
                : TotpAccountGrid(
                    accounts: filtered,
                    state: state,
                    onCopy: _copyCode,
                    onEdit: _edit,
                    onCopyUri: _copyUri,
                    onDelete: _delete,
                    onAdvance: _advance,
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _showAddOptions() {
    return TotpAddSheet.show(
      context,
      onScan: _openScan,
      onManual: _addManually,
      onImport: _openImport,
    );
  }

  Future<void> _addManually() async {
    final account = await TotpAccountFormDialog.show(context);
    if (account == null || !mounted) return;
    await context.read<TotpAuthState>().addAccount(account);
    if (!mounted) return;
    _snack(AppLocalizations.of(context).totpAccountAdded(account.title));
  }

  Future<void> _openScan() async {
    final payload = await TotpScanDialog.show(context);
    if (payload == null || !mounted) return;
    try {
      final result = await TotpImporter.parseText(payload);
      if (!mounted) return;
      final added = await context.read<TotpAuthState>().importAccounts(
        result.accounts,
      );
      if (!mounted) return;
      _reportImport(added, result.accounts.length - added);
    } on TotpImportException catch (e) {
      errorLog('[TotpAuthPage] Scanned payload rejected: ${e.code}');
      if (mounted) {
        _snack(AppLocalizations.of(context).totpNotOtpQr, error: true);
      }
    }
  }

  Future<void> _openImport() async {
    final result = await TotpImportDialog.show(context);
    if (result == null || !mounted) return;
    final added = await context.read<TotpAuthState>().importAccounts(
      result.accounts,
    );
    if (!mounted) return;
    _reportImport(added, result.accounts.length - added);
  }

  void _reportImport(int added, int skipped) {
    final l10n = AppLocalizations.of(context);
    if (added == 0) {
      _snack(l10n.totpImportNothing, error: true);
    } else {
      _snack(l10n.totpImportSummary(added, skipped));
    }
  }

  Future<void> _openExport() async {
    final state = context.read<TotpAuthState>();
    final l10n = AppLocalizations.of(context);
    final selection = await TotpExportDialog.show(
      context,
      accountCount: state.accounts.length,
    );
    if (selection == null || !mounted) return;

    try {
      final content = await state.buildExport(
        selection.format,
        password: selection.password,
      );
      if (!mounted) return;
      await FileSaveHelper.saveFile(
        context: context,
        suggestedName: TotpBackup.suggestedFileName(selection.format),
        bytes: Uint8List.fromList(utf8.encode(content)),
        acceptedTypeGroups: [
          XTypeGroup(
            label: l10n.totpBackupFileType,
            extensions: [selection.format.fileExtension],
            mimeTypes: [selection.format.mimeType],
          ),
        ],
        successMessageAndroid: l10n.totpBackupSaved,
        successMessageGeneralBuilder: (_) => l10n.totpBackupSaved,
      );
    } catch (e) {
      errorLog('[TotpAuthPage] Export failed: $e');
      if (mounted) {
        _snack(l10n.totpExportFailed(e.toString()), error: true);
      }
    }
  }

  Future<void> _syncNow() async {
    final appState = context.read<AppState>();
    final totpState = context.read<TotpAuthState>();
    final l10n = AppLocalizations.of(context);
    if (_syncing || appState.isSyncing) return;
    if (!ToolSyncHelper.ensureCanSync(
      context,
      TotpAuthTool.config.id,
      onBlocked: (msg) => _snack(msg, error: true),
    )) {
      return;
    }
    setState(() => _syncing = true);
    try {
      final results = await appState.syncWithBackend([TotpSyncDelegate()]);
      if (results == null) {
        if (mounted) _snack(l10n.totpSyncNotConfigured, error: true);
        return;
      }
      await totpState.reload();
      if (!mounted) return;
      _snack(
        l10n.totpSyncFinished(
          results['pulled'] ?? 0,
          results['pushed'] ?? 0,
          results['deleted'] ?? 0,
        ),
      );
    } catch (e) {
      errorLog('[TotpAuthPage] Manual sync failed: $e');
      if (mounted) {
        if (_isPasswordMismatch(e)) {
          await _offerBackendPassword();
          return;
        }
        _snack(l10n.totpSyncFailed(syncErrorMessage(e, l10n)), error: true);
      }
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  bool _isPasswordMismatch(Object error) =>
      error is SyncPasswordMismatchException ||
      (error is SyncFailures && error.failures.values.any(_isPasswordMismatch));

  Future<void> _changePassword() async {
    final state = context.read<TotpAuthState>();
    final appState = context.read<AppState>();
    final changed = await TotpPasswordChangeDialog.show(
      context,
      adopt: false,
      submit: (current, password) =>
          state.changePassword(appState, current, password),
    );
    if (changed == true && mounted) {
      _snack(AppLocalizations.of(context).totpPasswordChanged);
    }
  }

  Future<void> _offerBackendPassword() async {
    final state = context.read<TotpAuthState>();
    if (!state.lockController.unlocked || state.rotationPending) return;
    final appState = context.read<AppState>();
    final changed = await TotpPasswordChangeDialog.show(
      context,
      adopt: true,
      submit: (_, password) => state.adoptBackendPassword(appState, password),
    );
    if (changed != true || !mounted) return;
    try {
      await appState.syncWithBackend([TotpSyncDelegate()]);
      await state.reload();
      if (mounted) _snack(AppLocalizations.of(context).totpPasswordChanged);
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        _snack(l10n.totpSyncFailed(syncErrorMessage(e, l10n)), error: true);
      }
    }
  }

  Future<void> _resumeRotation() async {
    if (_syncing) return;
    final state = context.read<TotpAuthState>();
    final appState = context.read<AppState>();
    setState(() => _syncing = true);
    try {
      await state.resumePasswordRotation(appState);
      if (mounted) _snack(AppLocalizations.of(context).totpPasswordChanged);
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        _snack(l10n.totpSyncFailed(syncErrorMessage(e, l10n)), error: true);
      }
    } finally {
      if (mounted) setState(() => _syncing = false);
    }
  }

  void _copyCode(TotpAccount account) {
    final state = context.read<TotpAuthState>();
    final l10n = AppLocalizations.of(context);
    final code = state.codeFor(account);
    Clipboard.setData(ClipboardData(text: code));
    _snack(l10n.totpCodeCopied(account.title));
  }

  void _copyUri(TotpAccount account) {
    final l10n = AppLocalizations.of(context);
    Clipboard.setData(ClipboardData(text: account.otpAuthUri));
    _snack(l10n.totpUriCopied);
  }

  Future<void> _edit(TotpAccount account) async {
    final updated = await TotpAccountFormDialog.show(context, initial: account);
    if (updated == null || !mounted) return;
    await context.read<TotpAuthState>().updateAccount(updated);
  }

  Future<void> _advance(TotpAccount account) async {
    await context.read<TotpAuthState>().advanceCounter(account);
  }

  Future<void> _delete(TotpAccount account) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await ConfirmActionDialog.show(
      context: context,
      title: l10n.totpDeleteTitle,
      message: l10n.totpDeleteMessage(
        account.title.isEmpty ? l10n.totpUnnamedAccount : account.title,
      ),
      cancelLabel: l10n.commonCancel,
      confirmLabel: l10n.commonDelete,
      confirmColor: AppTheme.accentRed,
    );
    if (confirmed == true && mounted) {
      await context.read<TotpAuthState>().deleteAccount(account.id);
    }
  }

  void _snack(String message, {bool error = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: error ? AppTheme.accentRed : null,
        ),
      );
  }
}

class _NoResults extends StatelessWidget {
  final String query;

  const _NoResults({required this.query});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off,
              size: 40,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 8),
            Text(
              AppLocalizations.of(context).totpNoResults(query.trim()),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
