import 'package:freezed_annotation/freezed_annotation.dart';

part 'festival.freezed.dart';
part 'festival.g.dart';

/// Festival — a recurring occasion the marketplace plans around.
@freezed
abstract class Festival with _$Festival {
  const factory Festival({
    required String id,
    required String name,
    required DateTime date,
    required String emoji,

    /// Items currently bookable for this festival, across all Sirsi makers.
    required int itemCount,

    /// Optional swatch override for the festival card. Falls back to saffron.
    String? kickerHex,
  }) = _Festival;

  const Festival._();

  factory Festival.fromJson(Map<String, dynamic> json) =>
      _$FestivalFromJson(json);

  /// Days from [from] until the festival. Negative if the festival has
  /// passed.
  int daysFrom(DateTime from) {
    final t = DateTime(from.year, from.month, from.day);
    final d = DateTime(date.year, date.month, date.day);
    return d.difference(t).inDays;
  }
}
