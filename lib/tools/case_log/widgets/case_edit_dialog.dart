import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/tools/case_log/case_log_export.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
import 'package:tool_lab/widgets/responsive_alert_dialog.dart';

class CaseEditResult {
  final String title;
  final String counterparty;
  final String reference;
  final CaseStatus status;
  final String summary;
  final String nextStep;
  final int? deadlineAt;

  const CaseEditResult({
    required this.title,
    required this.counterparty,
    required this.reference,
    required this.status,
    required this.summary,
    required this.nextStep,
    this.deadlineAt,
  });
}

class CaseEditDialog extends StatefulWidget {
  final CaseRecord? existing;

  const CaseEditDialog({super.key, this.existing});

  static Future<CaseEditResult?> show(
    BuildContext context, {
    CaseRecord? existing,
  }) => showDialog<CaseEditResult>(
    context: context,
    builder: (_) => CaseEditDialog(existing: existing),
  );

  @override
  State<CaseEditDialog> createState() => _CaseEditDialogState();
}

class _CaseEditDialogState extends State<CaseEditDialog> with DisposeCleanup {
  late final TextEditingController _title;
  late final TextEditingController _counterparty;
  late final TextEditingController _reference;
  late final TextEditingController _summary;
  late final TextEditingController _nextStep;
  late CaseStatus _status;
  DateTime? _deadline;
  String? _titleError;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _title = TextEditingController(text: e?.title ?? '');
    _counterparty = TextEditingController(text: e?.counterparty ?? '');
    _reference = TextEditingController(text: e?.reference ?? '');
    _summary = TextEditingController(text: e?.summary ?? '');
    _nextStep = TextEditingController(text: e?.nextStep ?? '');
    _status = e?.status ?? CaseStatus.actionNeeded;
    _deadline = e?.deadline;
    onDispose(_title.dispose);
    onDispose(_counterparty.dispose);
    onDispose(_reference.dispose);
    onDispose(_summary.dispose);
    onDispose(_nextStep.dispose);
  }

  Future<void> _pickDeadline() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline ?? now.add(const Duration(days: 14)),
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 10),
    );
    if (picked != null) {
      setState(() => _deadline = DateTime(picked.year, picked.month, picked.day));
    }
  }

  void _submit() {
    final l10n = AppLocalizations.of(context);
    if (_title.text.trim().isEmpty) {
      setState(() => _titleError = l10n.caseLogTitleRequired);
      return;
    }
    Navigator.of(context).pop(
      CaseEditResult(
        title: _title.text.trim(),
        counterparty: _counterparty.text.trim(),
        reference: _reference.text.trim(),
        status: _status,
        summary: _summary.text.trim(),
        nextStep: _nextStep.text.trim(),
        deadlineAt: _deadline?.millisecondsSinceEpoch,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dateFmt = DateFormat.yMMMd(l10n.localeName);

    return ResponsiveAlertDialog(
      scrollable: true,
      title: Text(
        widget.existing == null ? l10n.caseLogNewCase : l10n.caseLogEditCase,
      ),
      content: SizedBox(
        width: 460,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _title,
              autofocus: widget.existing == null,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.caseLogFieldTitle,
                hintText: l10n.caseLogFieldTitleHint,
                errorText: _titleError,
              ),
              onChanged: (_) {
                if (_titleError != null) setState(() => _titleError = null);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _counterparty,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l10n.caseLogFieldCounterparty,
                hintText: l10n.caseLogFieldCounterpartyHint,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _reference,
              decoration: InputDecoration(
                labelText: l10n.caseLogFieldReference,
                hintText: l10n.caseLogFieldReferenceHint,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              l10n.caseLogFieldStatus,
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final s in CaseStatus.values)
                  ChoiceChip(
                    label: Text(CaseLogExport.statusLabel(s, l10n)),
                    selected: _status == s,
                    onSelected: (_) => setState(() => _status = s),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                OutlinedButton.icon(
                  onPressed: _pickDeadline,
                  icon: const Icon(Icons.event_outlined, size: 18),
                  label: Text(
                    _deadline == null
                        ? l10n.caseLogFieldDeadline
                        : dateFmt.format(_deadline!),
                  ),
                ),
                if (_deadline != null)
                  IconButton(
                    icon: const Icon(Icons.close, size: 18),
                    tooltip: l10n.caseLogNoDeadline,
                    onPressed: () => setState(() => _deadline = null),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _summary,
              maxLines: 3,
              minLines: 2,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.caseLogFieldSummary,
                hintText: l10n.caseLogFieldSummaryHint,
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _nextStep,
              maxLines: 2,
              minLines: 1,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.caseLogFieldNextStep,
                hintText: l10n.caseLogFieldNextStepHint,
                alignLabelWithHint: true,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.commonSave)),
      ],
    );
  }
}
