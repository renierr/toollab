import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/tools/case_log/case_log_state.dart';
import 'package:tool_lab/tools/case_log/widgets/case_detail_pane.dart';

class CaseDetailPage extends StatelessWidget {
  final String caseId;

  const CaseDetailPage({super.key, required this.caseId});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = context.select<CaseLogState, String>(
      (s) => s.caseById(caseId)?.title ?? l10n.toolNameCaseLog,
    );

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: CaseDetailPane(
        caseId: caseId,
        onDeleted: () {
          if (Navigator.of(context).canPop()) Navigator.of(context).pop();
        },
      ),
    );
  }
}
