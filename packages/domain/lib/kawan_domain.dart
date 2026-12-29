/// Pure rules for the synthetic, offline Kawan Atlas demonstration.
library;

enum AgePath { unresolved, underSeven, child, teen, adult }

AgePath agePath(DateTime? birth, DateTime now) {
  if (birth == null || birth.isAfter(now) || birth.year < now.year - 120) {
    return AgePath.unresolved;
  }
  final years =
      now.year -
      birth.year -
      ((now.month < birth.month ||
              (now.month == birth.month && now.day < birth.day))
          ? 1
          : 0);
  if (years < 7) return AgePath.underSeven;
  if (years < 13) return AgePath.child;
  if (years < 18) return AgePath.teen;
  return AgePath.adult;
}

abstract interface class Clock {
  DateTime get now;
}

class DemoClock implements Clock {
  DemoClock([DateTime? initial])
    : _now = initial ?? DateTime.utc(2026, 12, 18, 23); // 06:00 WIB.
  DateTime _now;
  @override
  DateTime get now => _now;
  void advance(Duration duration) => _now = _now.add(duration);
  void reset() => _now = DateTime.utc(2026, 12, 18, 23);
}

enum Access { yes, no, unknown }

enum EventStatus { confirmed, planned, cancelled, suspended }

class DemoEvent {
  const DemoEvent({
    required this.id,
    required this.title,
    required this.host,
    required this.venue,
    required this.district,
    required this.start,
    required this.access,
    required this.x,
    required this.y,
    this.seated = false,
    this.beginner = true,
    this.free = true,
    this.status = EventStatus.confirmed,
  });
  final String id, title, host, venue, district;
  final DateTime start;
  final Access access;
  final double x, y;
  final bool seated, beginner, free;
  final EventStatus status;
  DemoEvent withStatus(EventStatus value) => DemoEvent(
    id: id,
    title: title,
    host: host,
    venue: venue,
    district: district,
    start: start,
    access: access,
    x: x,
    y: y,
    seated: seated,
    beginner: beginner,
    free: free,
    status: value,
  );
}

class EventFilter {
  const EventFilter({
    this.stepFree = false,
    this.beginner = false,
    this.free = false,
    this.seated = false,
  });
  final bool stepFree, beginner, free, seated;
  bool includes(DemoEvent e) =>
      e.status != EventStatus.cancelled &&
      e.status != EventStatus.suspended &&
      (!stepFree || e.access == Access.yes) &&
      (!beginner || e.beginner) &&
      (!free || e.free) &&
      (!seated || e.seated);
}

List<DemoEvent> browse(
  Iterable<DemoEvent> events,
  EventFilter filter,
  String district,
) =>
    events
        .where(
          (e) =>
              (district == 'all' || e.district == district) &&
              filter.includes(e),
        )
        .toList()
      ..sort((a, b) {
        final byStart = a.start.compareTo(b.start);
        if (byStart != 0) return byStart;
        final byHost = a.host.compareTo(b.host);
        return byHost != 0 ? byHost : a.id.compareTo(b.id);
      });

class DemoPlan {
  const DemoPlan(this.eventId, {this.cancelled = false, this.reminder = false});
  final String eventId;
  final bool cancelled, reminder;
  DemoPlan cancel() => DemoPlan(eventId, cancelled: true, reminder: false);
}

/// Only a closed poll may reveal a qualifying winner; never expose counts.
int? releasedWinner(
  List<int> ballots,
  int optionCount, {
  required bool closed,
}) {
  if (!closed || ballots.length < 10 || optionCount < 2) return null;
  final counts = List<int>.filled(optionCount, 0);
  for (final vote in ballots) {
    if (vote < 0 || vote >= optionCount) return null;
    counts[vote]++;
  }
  final largest = counts.reduce((a, b) => a > b ? a : b);
  if (largest < 5 || counts.where((count) => count == largest).length != 1) {
    return null;
  }
  return counts.indexOf(largest);
}

List<DemoEvent> demoEvents() => [
  DemoEvent(
    id: 'loop',
    title: 'Saturday Easy Loop',
    host: 'Harbor Walk Collective',
    venue: 'East Gate · Public park',
    district: 'harbor',
    start: DateTime.utc(2026, 12, 19, 0),
    access: Access.unknown,
    x: .30,
    y: .34,
  ),
  DemoEvent(
    id: 'stretch',
    title: 'Seated & standing stretch',
    host: 'Harbor Walk Collective',
    venue: 'Canal Pavilion',
    district: 'harbor',
    start: DateTime.utc(2026, 12, 19, 2),
    access: Access.yes,
    seated: true,
    x: .67,
    y: .43,
  ),
  DemoEvent(
    id: 'garden',
    title: 'Garden morning stroll',
    host: 'North Commons',
    venue: 'North Garden',
    district: 'north',
    start: DateTime.utc(2026, 12, 19, 3),
    access: Access.yes,
    x: .52,
    y: .21,
  ),
  DemoEvent(
    id: 'roll',
    title: 'Sunday easy roll',
    host: 'North Commons',
    venue: 'North Garden',
    district: 'north',
    start: DateTime.utc(2026, 12, 20, 1),
    access: Access.yes,
    seated: true,
    x: .52,
    y: .21,
  ),
  DemoEvent(
    id: 'steps',
    title: 'Steps by the water',
    host: 'Harbor Walk Collective',
    venue: 'Canal Pavilion',
    district: 'harbor',
    start: DateTime.utc(2026, 12, 20, 2),
    access: Access.no,
    x: .67,
    y: .43,
  ),
  DemoEvent(
    id: 'cancelled',
    title: 'Monday morning loop',
    host: 'North Commons',
    venue: 'North Garden',
    district: 'north',
    start: DateTime.utc(2026, 12, 21, 0),
    access: Access.unknown,
    status: EventStatus.cancelled,
    x: .52,
    y: .21,
  ),
];
