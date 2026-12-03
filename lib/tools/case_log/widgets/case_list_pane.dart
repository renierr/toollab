import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:tool_lab/core/tool_page_state.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/tools/case_log/case_log_state.dart';
import 'package:tool_lab/tools/case_log/models/case_record.dart';
import 'package:tool_lab/tools/case_log/widgets/case_card.dart';

class CaseListPane extends StatefulWidget {
  final bool splitMode;
  final ValueChanged<CaseRecord> onSelect;
  final VoidCallback onCreate;

  const CaseListPane({
    super.key,
    required this.splitMode,
    required this.onSelect,
    required this.onCreate,
  });

  @override
  State<CaseListPane> createState() => _CaseListPaneState();
}

class _CaseListPaneState extends State<CaseListPane> with DisposeCleanup {
  late final TextEditingController _searchController = TextEditingController();
  Timer? _searchDebounce;
  bool _hasSearchText = false;

  @override
  void initState() {
    super.initState();
    final initialQuery = context.read<CaseLogState>().query;
    if (initialQuery.isNotEmpty) {
      _searchController.text = initialQuery;
      _hasSearchText = true;
    }
    onDispose(_searchController.dispose);
    onDispose(() => _searchDebounce?.cancel());
  }

  void _onSearchChanged(String value) {
    final hasText = value.isNotEmpty;
    if (hasText != _hasSearchText) {
      setState(() => _hasSearchText = hasText);
    }
    _searchDebounce?.cancel();
    _searchDebounce = Timer(const Duration(milliseconds: 180), () {
      if (mounted) context.read<CaseLogState>().setQuery(value);
    });
  }

  void _clearSearch() {
    _searchDebounce?.cancel();
    _searchController.clear();
    if (_hasSearchText) setState(() => _hasSearchText = false);
    context.read<CaseLogState>().setQuery('');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = context.watch<CaseLogState>();
    final cases = state.filteredCases;
    final theme = Theme.of(context);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          child: TextField(
            controller: _searchController,
            onChanged: _onSearchChanged,
            decoration: InputDecoration(
              hintText: l10n.caseLogSearchHint,
              prefixIcon: const Icon(Icons.search, size: 20),
              suffixIcon: _hasSearchText
                  ? IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: _clearSearch,
                    )
                  : null,
              isDense: true,
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        SizedBox(
          height: 44,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            children: [
              _FilterChip(
                label: l10n.caseLogFilterActive,
                selected: state.filter == CaseLogFilter.active,
                onTap: () => state.setFilter(CaseLogFilter.active),
              ),
              _FilterChip(
                label: l10n.caseLogStatusActionNeeded,
                selected: state.filter == CaseLogFilter.actionNeeded,
                onTap: () => state.setFilter(CaseLogFilter.actionNeeded),
              ),
              _FilterChip(
                label: l10n.caseLogStatusWaiting,
                selected: state.filter == CaseLogFilter.waiting,
                onTap: () => state.setFilter(CaseLogFilter.waiting),
              ),
              _FilterChip(
                label: l10n.caseLogStatusDeadline,
                selected: state.filter == CaseLogFilter.deadline,
                onTap: () => state.setFilter(CaseLogFilter.deadline),
              ),
              _FilterChip(
                label: l10n.caseLogStatusClosed,
                selected: state.filter == CaseLogFilter.closed,
                onTap: () => state.setFilter(CaseLogFilter.closed),
              ),
              _FilterChip(
                label: l10n.caseLogFilterAll,
                selected: state.filter == CaseLogFilter.all,
                onTap: () => state.setFilter(CaseLogFilter.all),
              ),
            ],
          ),
        ),
        Expanded(
          child: state.loading && !state.loaded
              ? const Center(child: CircularProgressIndicator())
              : cases.isEmpty
              ? _EmptyState(
                  hasAnyCases: state.allCases.isNotEmpty,
                  onCreate: widget.onCreate,
                  theme: theme,
                )
              : ListView.builder(
                  padding: const EdgeInsets.only(top: 4, bottom: 84),
                  itemCount: cases.length,
                  itemBuilder: (context, index) {
                    final record = cases[index];
                    return CaseCard(
                      record: record,
                      entryCount: state.entryCount(record.shortId),
                      lastActivityAt: state
                          .latestEntry(record.shortId)
                          ?.occurredAt,
                      selected:
                          widget.splitMode &&
                          state.selectedCaseId == record.shortId,
                      onTap: () => widget.onSelect(record),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        visualDensity: VisualDensity.compact,
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final bool hasAnyCases;
  final VoidCallback onCreate;
  final ThemeData theme;

  const _EmptyState({
    required this.hasAnyCases,
    required this.onCreate,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.topic_outlined,
              size: 48,
              color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 12),
            Text(
              hasAnyCases ? l10n.caseLogNoMatches : l10n.caseLogEmptyTitle,
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            if (!hasAnyCases) ...[
              const SizedBox(height: 6),
              Text(
                l10n.caseLogEmptySubtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: onCreate,
                icon: const Icon(Icons.add),
                label: Text(l10n.caseLogNewCase),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
