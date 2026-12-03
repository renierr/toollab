import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/helpers/tool_sync_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/providers/app_state.dart';
import 'package:tool_lab/tools/case_log/case_log_state.dart';
import 'package:tool_lab/tools/case_log/config.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
import 'package:tool_lab/tools/case_log/widgets/case_detail_pane.dart';
import 'package:tool_lab/tools/case_log/widgets/case_detail_page.dart';
import 'package:tool_lab/tools/case_log/widgets/case_edit_page.dart';
import 'package:tool_lab/tools/case_log/widgets/case_import_page.dart';
import 'package:tool_lab/tools/case_log/widgets/case_list_pane.dart';
import 'package:tool_lab/widgets/responsive_layout.dart';
import 'package:tool_lab/widgets/tool_layout.dart';

class CaseLogPage extends StatefulWidget {
  const CaseLogPage({super.key});

  @override
  State<CaseLogPage> createState() => _CaseLogPageState();
}

class _CaseLogPageState extends State<CaseLogPage> with DisposeCleanup {
  bool _openedInitialNarrow = false;
  String? _initialSelectedId;

  @override
  void initState() {
    super.initState();
    _initialSelectedId = context.read<CaseLogState>().selectedCaseId;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final appState = context.read<AppState>();
      final state = context.read<CaseLogState>();
      state.attachSyncHost(appState);
      unawaited(
        state.load().then((_) {
          if (!mounted) return;
          if (appState.syncsTool(CaseLogTool.config.id)) {
            unawaited(state.syncNow(appState, quiet: true));
          }
        }),
      );
    });
  }

  Future<void> _createCase(bool splitMode) async {
    final result = await CaseEditPage.push(context);
    if (result == null || !mounted) return;
    _openedInitialNarrow = true;
    final state = context.read<CaseLogState>();
    final created = await state.createCase(
      title: result.title,
      contacts: result.contacts,
      reference: result.reference,
      status: result.status,
      summary: result.summary,
      nextStep: result.nextStep,
      deadlineAt: result.deadlineAt,
      tags: result.tags,
    );
    if (!mounted || splitMode) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CaseDetailPage(caseId: created.shortId),
      ),
    );
  }

  Future<void> _selectCase(CaseRecord record, bool splitMode) async {
    _openedInitialNarrow = true;
    context.read<CaseLogState>().selectCase(record.shortId);
    if (splitMode) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CaseDetailPage(caseId: record.shortId),
      ),
    );
  }

  Future<void> _openImport(bool splitMode) async {
    _openedInitialNarrow = true;
    final created = await CaseImportPage.push(context);
    if (created == null || !mounted || splitMode) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CaseDetailPage(caseId: created.shortId),
      ),
    );
  }

  Future<void> _syncNow() async {
    final l10n = AppLocalizations.of(context);
    final appState = context.read<AppState>();
    final state = context.read<CaseLogState>();
    final messenger = ScaffoldMessenger.of(context);
    if (!ToolSyncHelper.ensureCanSync(context, CaseLogTool.config.id)) return;
    final error = await state.syncNow(appState);
    if (!mounted || error == null) return;
    messenger.showSnackBar(SnackBar(content: Text(l10n.coreSyncFailed(error))));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final loaded = context.select<CaseLogState, bool>((s) => s.loaded);
    final syncing = context.select<CaseLogState, bool>((s) => s.syncing);
    final selectedCaseId = context.select<CaseLogState, String?>(
      (s) => s.selectedCaseId,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final split = constraints.canSplit;

        // When navigated here from Todo with a pre-selected case on narrow
        // screens, push the detail page once automatically.
        if (!split &&
            !_openedInitialNarrow &&
            loaded &&
            _initialSelectedId != null &&
            selectedCaseId == _initialSelectedId) {
          final id = _initialSelectedId!;
          _openedInitialNarrow = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => CaseDetailPage(caseId: id),
              ),
            );
          });
        }

        return ToolLayout(
          title: CaseLogTool.config.localizedName(l10n),
          actions: [
            IconButton(
              icon: syncing
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.sync),
              tooltip: l10n.coreSyncNow,
              onPressed: syncing ? null : _syncNow,
            ),
            PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'import') _openImport(split);
              },
              itemBuilder: (_) => [
                PopupMenuItem(
                  value: 'import',
                  child: ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.file_upload_outlined),
                    title: Text(l10n.caseLogImportMenu),
                  ),
                ),
              ],
            ),
          ],
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _createCase(split),
            icon: const Icon(Icons.add),
            label: Text(l10n.caseLogNewCase),
          ),
          child: split
              ? Row(
                  children: [
                    SizedBox(
                      width: 360,
                      child: CaseListPane(
                        splitMode: true,
                        onSelect: (r) => _selectCase(r, true),
                        onCreate: () => _createCase(true),
                      ),
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(
                      child: selectedCaseId != null
                          ? CaseDetailPane(caseId: selectedCaseId)
                          : _EmptyDetailPlaceholder(
                              hint: l10n.caseLogSelectHint,
                            ),
                    ),
                  ],
                )
              : CaseListPane(
                  splitMode: false,
                  onSelect: (r) => _selectCase(r, false),
                  onCreate: () => _createCase(false),
                ),
        );
      },
    );
  }
}

class _EmptyDetailPlaceholder extends StatelessWidget {
  final String hint;

  const _EmptyDetailPlaceholder({required this.hint});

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
              Icons.topic_outlined,
              size: 48,
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 12),
            Text(
              hint,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
