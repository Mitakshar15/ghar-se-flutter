import 'package:intl/intl.dart';

/// Rupee formatter using Indian thousands grouping (1,23,456 not 123,456).
/// Returns "₹35", "₹1,250", "₹42,380" — never with paise.
///
/// Mirrors `gharse-web/src/lib/utils/format.ts#formatRupees`.
String formatRupees(int rupees) {
  final f = NumberFormat.decimalPattern('en_IN');
  return '₹${f.format(rupees)}';
}

/// "4 days" / "1 day" / "today" — human countdown labels.
String formatDaysAway(int days) {
  if (days <= 0) return 'today';
  if (days == 1) return 'tomorrow';
  return '$days days';
}

/// "1.2 km" / "850 m" — distance label with right precision per band.
String formatDistanceKm(double km) {
  if (km < 1) return '${(km * 1000).round()} m';
  if (km < 10) return '${km.toStringAsFixed(1)} km';
  return '${km.round()} km';
}
