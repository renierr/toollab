import 'package:flutter/foundation.dart' show listEquals;
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/theme/theme.dart';
import 'package:tool_lab/tools/case_log/case_log_export.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
import 'package:tool_lab/widgets/markdown_editor_field.dart';
import 'package:tool_lab/widgets/markdown_text_editing_controller.dart';
import 'package:tool_lab/widgets/readable_width.dart';
import 'package:tool_lab/widgets/unsaved_changes_dialog.dart';

class CaseEditResult {
  final String title;
  final List<String> contacts;
  final String reference;
  final CaseStatus status;
  final String summary;
  final String nextStep;
  final int? deadlineAt;

  const CaseEditResult({
    required this.title,
    required this.contacts,
    required this.reference,
    required this.status,
    required this.summary,
    required this.nextStep,
    this.deadlineAt,
  });
}

class CaseEditPage extends StatefulWidget {
  final CaseRecord? existing;

  const CaseEditPage({super.key, this.existing});

  static Future<CaseEditResult?> push(
    BuildContext context, {
    CaseRecord? existing,
  }) => Navigator.of(context).push<CaseEditResult>(
    MaterialPageRoute(builder: (_) => CaseEditPage(existing: existing)),
  );

  @override
  State<CaseEditPage> createState() => _CaseEditPageState();
}

class _CaseEditPageState extends State<CaseEditPage> with DisposeCleanup {
  late final TextEditingController _title;
  late final TextEditingController _contactInput;
  late final TextEditingController _reference;
  late final MarkdownTextEditingController _summary;
  late final TextEditingController _nextStep;
  late List<String> _contacts;
  late CaseStatus _status;
  DateTime? _deadline;
  String? _titleError;
  late final String _initialTitle;
  late final List<String> _initialContacts;
  late final String _initialReference;
  late final CaseStatus _initialStatus;
  late final String _initialSummary;
  late final String _initialNextStep;
  late final DateTime? _initialDeadline;

  @override
  void initState() {
    super.initState();
    final e = widget.existing;
    _initialTitle = e?.title ?? '';
    _initialContacts = [...?e?.contacts];
    _initialReference = e?.reference ?? '';
    _initialStatus = e?.status ?? CaseStatus.actionNeeded;
    _initialSummary = e?.summary ?? '';
    _initialNextStep = e?.nextStep ?? '';
    _initialDeadline = e?.deadline;
    _title = TextEditingController(text: _initialTitle);
    _contactInput = TextEditingController();
    _reference = TextEditingController(text: _initialReference);
    _summary = MarkdownTextEditingController(
      text: _initialSummary,
      accentColor: AppTheme.accentAmberLight,
    );
    _nextStep = TextEditingController(text: _initialNextStep);
    _contacts = [..._initialContacts];
    _status = _initialStatus;
    _deadline = _initialDeadline;
    onDispose(_title.dispose);
    onDispose(_contactInput.dispose);
    onDispose(_reference.dispose);
    onDispose(_summary.dispose);
    onDispose(_nextStep.dispose);
  }

  bool get _hasChanges =>
      _title.text != _initialTitle ||
      _contactInput.text.trim().isNotEmpty ||
      !listEquals(_contacts, _initialContacts) ||
      _reference.text != _initialReference ||
      _status != _initialStatus ||
      _summary.text != _initialSummary ||
      _nextStep.text != _initialNextStep ||
      _deadline != _initialDeadline;

  Future<void> _handleBack() async {
    if (!_hasChanges) {
      Navigator.of(context).pop();
      return;
    }
    final action = await UnsavedChangesDialog.show(context);
    if (!mounted) return;
    switch (action) {
      case UnsavedChangesAction.discard:
        Navigator.of(context).pop();
      case UnsavedChangesAction.save:
        _submit();
      case UnsavedChangesAction.keepEditing:
        break;
    }
  }

  void _addContact() {
    final value = _contactInput.text.trim();
    if (value.isEmpty) return;
    if (!_contacts.contains(value)) {
      setState(() => _contacts.add(value));
    }
    _contactInput.clear();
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
      setState(
        () => _deadline = DateTime(picked.year, picked.month, picked.day),
      );
    }
  }

  void _submit() {
    final l10n = AppLocalizations.of(context);
    if (_title.text.trim().isEmpty) {
      setState(() => _titleError = l10n.caseLogTitleRequired);
      return;
    }
    // Include any pending typed contact that the user did not hit "+" on yet.
    final pending = _contactInput.text.trim();
    final contacts = [
      ..._contacts,
      if (pending.isNotEmpty && !_contacts.contains(pending)) pending,
    ];
    Navigator.of(context).pop(
      CaseEditResult(
        title: _title.text.trim(),
        contacts: contacts,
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
    final theme = Theme.of(context);
    final dateFmt = DateFormat.yMMMd(l10n.localeName);

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _handleBack();
      },
      child: Scaffold(
      appBar: AppBar(
        title: Text(
          widget.existing == null ? l10n.caseLogNewCase : l10n.caseLogEditCase,
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilledButton(
              onPressed: _submit,
              child: Text(l10n.commonSave),
            ),
          ),
        ],
      ),
      body: ReadableScrollPadding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
        builder: (context, padding) => ListView(
          padding: padding,
          children: [
            Semantics(
              container: true,
              explicitChildNodes: true,
              child: TextField(
                controller: _title,
                autofocus: widget.existing == null,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  labelText: l10n.caseLogFieldTitle,
                  hintText: l10n.caseLogFieldTitleHint,
                  errorText: _titleError,
                  border: const OutlineInputBorder(),
                ),
                onChanged: (_) {
                  if (_titleError != null) setState(() => _titleError = null);
                },
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.caseLogContacts,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _contactInput,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _addContact(),
                    decoration: InputDecoration(
                      hintText: l10n.caseLogAddContactHint,
                      isDense: true,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton.tonalIcon(
                  onPressed: _addContact,
                  icon: const Icon(Icons.add, size: 18),
                  label: Text(l10n.caseLogAddContact),
                ),
              ],
            ),
            if (_contacts.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final contact in _contacts)
                    InputChip(
                      avatar: const Icon(Icons.person_outline, size: 16),
                      label: Text(contact),
                      onDeleted: () => setState(() => _contacts.remove(contact)),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 16),
            TextField(
              controller: _reference,
              decoration: InputDecoration(
                labelText: l10n.caseLogFieldReference,
                hintText: l10n.caseLogFieldReferenceHint,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              l10n.caseLogFieldStatus,
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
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
            const SizedBox(height: 16),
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
            const SizedBox(height: 16),
            MarkdownEditorField(
              controller: _summary,
              label: l10n.caseLogFieldSummary,
              hint: l10n.caseLogFieldSummaryHint,
              minLines: 4,
              accentColor: AppTheme.accentAmberLight,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nextStep,
              maxLines: 3,
              minLines: 1,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: l10n.caseLogFieldNextStep,
                hintText: l10n.caseLogFieldNextStepHint,
                alignLabelWithHint: true,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}
