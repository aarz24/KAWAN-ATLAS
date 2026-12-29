import 'package:kawan_domain/kawan_domain.dart';
import 'package:test/test.dart';

void main() {
  test('age boundaries and invalid dates', () {
    final now = DateTime(2026, 12, 19);
    expect(agePath(null, now), AgePath.unresolved);
    expect(agePath(DateTime(2027), now), AgePath.unresolved);
    expect(agePath(DateTime(2019, 12, 20), now), AgePath.underSeven);
    expect(agePath(DateTime(2019, 12, 19), now), AgePath.child);
    expect(agePath(DateTime(2013, 12, 19), now), AgePath.teen);
    expect(agePath(DateTime(2008, 12, 19), now), AgePath.adult);
  });
  test('step-free filter excludes unknown and no', () {
    final result = browse(
      demoEvents(),
      const EventFilter(stepFree: true, beginner: true, free: true),
      'all',
    );
    expect(result.map((e) => e.id), ['stretch', 'garden', 'roll']);
  });
  test('cancellation clears only the saved plan reminder', () {
    final plan = const DemoPlan('loop', reminder: true).cancel();
    expect(plan.cancelled, true);
    expect(plan.reminder, false);
  });
  test('poll cannot release counts before closing or below threshold', () {
    expect(releasedWinner([0, 0, 0, 0, 0, 0, 0, 0, 1], 2, closed: true), null);
    expect(
      releasedWinner([0, 0, 0, 0, 0, 0, 1, 1, 1, 1], 2, closed: false),
      null,
    );
    expect(
      releasedWinner([0, 0, 0, 0, 0, 1, 1, 1, 1, 1], 2, closed: true),
      null,
    );
    expect(
      releasedWinner([0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1], 2, closed: true),
      0,
    );
  });
}
