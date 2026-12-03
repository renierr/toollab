import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';

class CaseLogColors {
  CaseLogColors._();

  static Color forStatus(CaseStatus status) => switch (status) {
    CaseStatus.actionNeeded => AppTheme.statusBlue,
    CaseStatus.waiting => AppTheme.statusAmber,
    CaseStatus.deadline => AppTheme.statusRed,
    CaseStatus.closed => AppTheme.statusGreen,
  };

  static Color forDirection(CaseEntryDirection direction) =>
      switch (direction) {
        CaseEntryDirection.outgoing => AppTheme.accentBlue,
        CaseEntryDirection.incoming => AppTheme.accentGreen,
        CaseEntryDirection.call => AppTheme.accentAmberLight,
        CaseEntryDirection.note => AppTheme.accentPurple,
      };
}
