import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/tools/case_log/case_log_colors.dart';
import 'package:tool_lab/tools/case_log/case_log_export.dart';
import 'package:tool_lab/tools/case_log/models/case_entry.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';

IconData caseStatusIcon(CaseStatus status) => switch (status) {
  CaseStatus.actionNeeded => Icons.play_circle_outline,
  CaseStatus.waiting => Icons.hourglass_top_outlined,
  CaseStatus.deadline => Icons.event_busy_outlined,
  CaseStatus.closed => Icons.check_circle_outline,
};

IconData caseDirectionIcon(CaseEntryDirection direction) => switch (direction) {
  CaseEntryDirection.outgoing => Icons.north_east,
  CaseEntryDirection.incoming => Icons.south_west,
  CaseEntryDirection.call => Icons.call_outlined,
  CaseEntryDirection.note => Icons.edit_note_outlined,
};

IconData caseChannelIcon(CaseEntryChannel channel) => switch (channel) {
  CaseEntryChannel.email => Icons.mail_outline,
  CaseEntryChannel.letter => Icons.markunread_mailbox_outlined,
  CaseEntryChannel.phone => Icons.phone_outlined,
  CaseEntryChannel.chat => Icons.chat_bubble_outline,
  CaseEntryChannel.inPerson => Icons.people_outline,
  CaseEntryChannel.other => Icons.notes_outlined,
};

class CaseStatusBadge extends StatelessWidget {
  final CaseStatus status;
  final bool compact;

  const CaseStatusBadge({
    super.key,
    required this.status,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = CaseLogColors.forStatus(status);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 10,
        vertical: compact ? 3 : 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(caseStatusIcon(status), size: compact ? 13 : 15, color: color),
          const SizedBox(width: 4),
          Text(
            CaseLogExport.statusLabel(status, l10n),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
