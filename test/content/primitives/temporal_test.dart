import 'package:flutter_test/flutter_test.dart';
import 'package:gharse_mobile/content/primitives/temporal.dart';

void main() {
  final now = DateTime(2026, 8, 1, 10);

  group('DateWindow.isActiveAt', () {
    test('open-ended window is active', () {
      expect(const DateWindow().isActiveAt(now), isTrue);
    });

    test('past window is inactive', () {
      const w = DateWindow(activeFrom: '2026-01-01', activeUntil: '2026-02-01');
      expect(w.isActiveAt(now), isFalse);
    });

    test('current window is active', () {
      const w = DateWindow(activeFrom: '2026-07-01', activeUntil: '2026-09-06');
      expect(w.isActiveAt(now), isTrue);
    });

    test('future window is inactive', () {
      const w = DateWindow(activeFrom: '2026-12-01');
      expect(w.isActiveAt(now), isFalse);
    });
  });

  group('pickActive', () {
    test('returns null on empty', () {
      expect(pickActive(<DateWindow>[], now), isNull);
    });

    test('returns first matching, most-specific-first', () {
      const items = [
        DateWindow(activeFrom: '2026-07-15', activeUntil: '2026-08-15'),
        DateWindow(),
      ];
      expect(items.indexOf(pickActive(items, now)!), 0);
    });
  });

  group('daysUntil + formatDaysAway', () {
    test('rounds up so "later today" reads as 1', () {
      final result = daysUntil('2026-05-11T18:00:00', DateTime(2026, 5, 11, 8));
      expect(result, 1);
    });

    test('returns null for unparseable input', () {
      expect(daysUntil('not-a-date'), isNull);
    });

    test('formatDaysAway labels', () {
      expect(formatDaysAway(0), 'Today');
      expect(formatDaysAway(1), 'Tomorrow');
      expect(formatDaysAway(45), '45 days away');
      expect(formatDaysAway(-1), 'Passed');
      expect(formatDaysAway(null), '—');
    });
  });
}
