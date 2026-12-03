import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_model.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/tools/case_log/case_log_page.dart';
import 'package:tool_lab/tools/case_log/case_log_state.dart';
import 'package:tool_lab/tools/case_log/case_log_sync_delegate.dart';

class CaseLogTool {
  CaseLogTool._();

  static ToolModel get config => ToolModel(
    id: 'case-log',
    name: 'Case Log',
    description:
        'Track ongoing correspondence, deadlines and evidence chronologically',
    icon: Icons.topic_outlined,
    route: '/case-log',
    accentColor: AppTheme.accentAmberLight,
    sectionId: 'utilities',
    nameL10n: (l10n) => l10n.toolNameCaseLog,
    descriptionL10n: (l10n) => l10n.toolDescCaseLog,
    createPage: (_) => const CaseLogPage(),
    syncDelegateFactory: CaseLogSyncDelegate.new,
    onClose: (context) => context.read<CaseLogState>().release(),
    stateProviders: () => [
      ChangeNotifierProvider<CaseLogState>(create: (_) => CaseLogState()),
    ],
  );
}
