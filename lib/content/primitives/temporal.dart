/// DateWindow — used by any content that should auto-publish and auto-retire.
/// Mirrors the web's primitive.
///
/// Both fields are optional:
///   - Omit `activeFrom` to make the entry active from when it ships.
///   - Omit `activeUntil` to make the entry active forever (rare).
///
/// Dates are ISO 8601 strings, interpreted in device-local time (IST for our
/// Sirsi audience). For cross-region content, switch to explicit DateTime
/// in the selector layer, not on every entry.
class DateWindow {
  const DateWindow({this.activeFrom, this.activeUntil});

  final String? activeFrom;
  final String? activeUntil;

  bool isActiveAt(DateTime now) {
    if (activeFrom != null) {
      final from = DateTime.tryParse(activeFrom!);
      if (from == null || now.isBefore(from)) return false;
    }
    if (activeUntil != null) {
      final until = DateTime.tryParse(activeUntil!);
      if (until == null || now.isAfter(until)) return false;
    }
    return true;
  }
}

/// Pure selector — find the first entry in a list whose date window contains
/// `now`. Useful for festivals, marquees, banners. Order matters: most
/// specific FIRST, evergreen fallback LAST.
T? pickActive<T extends DateWindow>(List<T> items, [DateTime? now]) {
  final at = now ?? DateTime.now();
  for (final item in items) {
    if (item.isActiveAt(at)) return item;
  }
  return null;
}

/// Days until [isoDate]. Rounds UP so "later today" still reads as 1 day.
/// Returns null if the input is unparseable.
int? daysUntil(String isoDate, [DateTime? now]) {
  final target = DateTime.tryParse(isoDate);
  if (target == null) return null;
  final at = now ?? DateTime.now();
  final ms = target.millisecondsSinceEpoch - at.millisecondsSinceEpoch;
  return (ms / Duration.millisecondsPerDay).ceil();
}

/// Friendly relative label. Matches the web's `formatDaysAway` semantics.
String formatDaysAway(int? days) {
  if (days == null) return '—';
  if (days < 0) return 'Passed';
  if (days == 0) return 'Today';
  if (days == 1) return 'Tomorrow';
  return '$days days away';
}
