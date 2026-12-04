import 'content_lines.dart';

class IcsDate {
  final DateTime value;
  final bool allDay;

  /// UTC instants are shown in local time; floating and TZID times as written.
  final bool utc;

  const IcsDate(this.value, {this.allDay = false, this.utc = false});

  DateTime get display => utc ? value.toLocal() : value;

  static IcsDate? parse(ContentLine? line) {
    if (line == null) return null;
    final raw = line.rawValue.trim();
    final m = RegExp(
      r'^(\d{4})(\d{2})(\d{2})(?:T(\d{2})(\d{2})(\d{2})?(Z)?)?$',
    ).firstMatch(raw);
    if (m == null) return null;
    final y = int.parse(m[1]!), mo = int.parse(m[2]!), d = int.parse(m[3]!);
    if (m[4] == null) return IcsDate(DateTime(y, mo, d), allDay: true);
    final h = int.parse(m[4]!), mi = int.parse(m[5]!);
    final s = int.parse(m[6] ?? '0');
    if (m[7] != null) {
      return IcsDate(DateTime.utc(y, mo, d, h, mi, s), utc: true);
    }
    return IcsDate(DateTime(y, mo, d, h, mi, s));
  }
}

class IcsEvent {
  final String kind;
  final String summary;
  final IcsDate? start;
  final IcsDate? end;
  final String location;
  final String description;
  final String organizer;
  final List<String> attendees;
  final String status;
  final String recurrence;
  final String url;
  final String? timeZone;

  const IcsEvent({
    required this.kind,
    required this.summary,
    required this.start,
    required this.end,
    required this.location,
    required this.description,
    required this.organizer,
    required this.attendees,
    required this.status,
    required this.recurrence,
    required this.url,
    required this.timeZone,
  });
}

class IcsCalendar {
  final String name;
  final String method;
  final List<IcsEvent> events;

  const IcsCalendar(this.name, this.method, this.events);
}

class IcsParser {
  IcsParser._();

  static const _components = {'VEVENT', 'VTODO', 'VJOURNAL'};

  static IcsCalendar parse(List<int> bytes) {
    final lines = ContentLineReader.read(bytes);
    final events = <IcsEvent>[];
    var calName = '';
    var method = '';
    String? kind;
    var nested = 0;
    final props = <ContentLine>[];

    for (final line in lines) {
      if (line.name == 'BEGIN') {
        final comp = line.rawValue.trim().toUpperCase();
        if (kind != null) {
          nested++;
        } else if (_components.contains(comp)) {
          kind = comp;
          props.clear();
        }
        continue;
      }
      if (line.name == 'END') {
        if (kind == null) continue;
        if (nested > 0) {
          nested--;
          continue;
        }
        events.add(_build(kind, props));
        kind = null;
        continue;
      }
      if (kind != null && nested == 0) {
        props.add(line);
      } else if (kind == null) {
        if (line.name == 'X-WR-CALNAME') calName = line.text;
        if (line.name == 'METHOD') method = line.text;
      }
    }
    events.sort((a, b) {
      final x = a.start?.value, y = b.start?.value;
      if (x == null || y == null) return 0;
      return x.compareTo(y);
    });
    return IcsCalendar(calName, method, events);
  }

  static IcsEvent _build(String kind, List<ContentLine> props) {
    ContentLine? prop(String name) =>
        props.where((p) => p.name == name).firstOrNull;
    String text(String name) => prop(name)?.text.trim() ?? '';
    String person(ContentLine p) {
      final cn = p.param('CN');
      final mail = p.rawValue.replaceFirst(
        RegExp('^mailto:', caseSensitive: false),
        '',
      );
      return cn == null || cn.isEmpty ? mail : '$cn <$mail>';
    }

    final organizer = prop('ORGANIZER');
    final start = prop('DTSTART');
    return IcsEvent(
      kind: kind,
      summary: text('SUMMARY'),
      start: IcsDate.parse(start),
      end: IcsDate.parse(prop('DTEND') ?? prop('DUE')),
      location: text('LOCATION'),
      description: text('DESCRIPTION'),
      organizer: organizer == null ? '' : person(organizer),
      attendees: props.where((p) => p.name == 'ATTENDEE').map(person).toList(),
      status: text('STATUS'),
      recurrence: text('RRULE'),
      url: text('URL'),
      timeZone: start?.param('TZID'),
    );
  }
}
