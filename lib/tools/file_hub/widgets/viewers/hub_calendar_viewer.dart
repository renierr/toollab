import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:tool_lab/helpers/format_helper.dart';
import 'package:tool_lab/l10n/app_localizations.dart';
import 'package:tool_lab/widgets/info_card.dart';
import 'package:tool_lab/widgets/readable_width.dart';

import '../../formats/ics_parser.dart';
import 'hub_field_row.dart';
import 'hub_parsed_view.dart';
import 'hub_viewer_message.dart';

IcsCalendar _parse(Uint8List bytes) => IcsParser.parse(bytes);

class HubCalendarViewer extends StatelessWidget {
  final String path;

  const HubCalendarViewer({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return HubParsedView<IcsCalendar>(
      path: path,
      parse: _parse,
      builder: (context, calendar) {
        if (calendar.events.isEmpty) {
          return HubViewerMessage(
            icon: Icons.event_busy_outlined,
            message: l10n.fileHubCalendarEmpty,
          );
        }
        return ReadableScrollPadding(
          padding: const EdgeInsets.all(12),
          builder: (context, padding) => ListView.builder(
            padding: padding,
            itemCount: calendar.events.length + 1,
            itemBuilder: (context, i) => i == 0
                ? _CalendarHeader(calendar: calendar)
                : _EventCard(event: calendar.events[i - 1]),
          ),
        );
      },
    );
  }
}

class _CalendarHeader extends StatelessWidget {
  final IcsCalendar calendar;

  const _CalendarHeader({required this.calendar});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final parts = [
      if (calendar.name.isNotEmpty) calendar.name,
      if (calendar.method == 'REQUEST') l10n.fileHubCalendarInvitation,
      if (calendar.method == 'CANCEL') l10n.fileHubCalendarCancellation,
      l10n.fileHubCalendarEventCount(calendar.events.length),
    ];
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: Text(parts.join(' · '), style: theme.textTheme.titleSmall),
    );
  }
}

class _EventCard extends StatelessWidget {
  final IcsEvent event;

  const _EventCard({required this.event});

  static String _format(IcsDate date) => date.allDay
      ? FormatHelper.dateTime(date.display, style: DateStyle.dateOnly)
      : FormatHelper.dateTime(date.display);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final start = event.start;
    final end = event.end;
    final zone = event.timeZone;
    final when = [
      if (start != null) _format(start),
      if (end != null && !(end.allDay && start?.allDay == true)) _format(end),
    ].join(' – ');

    return InfoCard(
      icon: event.kind == 'VTODO'
          ? Icons.task_alt_outlined
          : Icons.event_outlined,
      title: event.summary.isEmpty ? l10n.fileHubNoSubject : event.summary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (when.isNotEmpty)
            HubFieldRow(
              label: l10n.fileHubCalendarWhen,
              value: zone == null ? when : '$when ($zone)',
            ),
          if (event.location.isNotEmpty)
            HubFieldRow(
              label: l10n.fileHubCalendarWhere,
              value: event.location,
            ),
          if (event.organizer.isNotEmpty)
            HubFieldRow(
              label: l10n.fileHubCalendarOrganizer,
              value: event.organizer,
            ),
          if (event.attendees.isNotEmpty)
            HubFieldRow(
              label: l10n.fileHubCalendarAttendees(event.attendees.length),
              value: event.attendees.join('\n'),
            ),
          if (event.recurrence.isNotEmpty)
            HubFieldRow(
              label: l10n.fileHubCalendarRepeats,
              value: event.recurrence,
            ),
          if (event.status.isNotEmpty)
            HubFieldRow(label: l10n.fileHubCalendarStatus, value: event.status),
          if (event.url.isNotEmpty) HubFieldRow(label: 'URL', value: event.url),
          if (event.description.isNotEmpty)
            HubFieldRow(
              label: l10n.fileHubCalendarDescription,
              value: event.description,
            ),
        ],
      ),
    );
  }
}
