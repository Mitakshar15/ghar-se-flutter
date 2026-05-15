import 'package:freezed_annotation/freezed_annotation.dart';

part 'capacity.freezed.dart';
part 'capacity.g.dart';

/// CapacityDay — maker-set daily order limit + how many are already booked.
@freezed
abstract class CapacityDay with _$CapacityDay {
  const factory CapacityDay({
    required DateTime date,

    /// Maker-set ceiling for new orders on this date.
    required int maxOrders,

    /// How many orders are already counted toward today's cap.
    required int bookedOrders,

    /// Optional festival association — drives festival markers on the cell.
    String? festivalId,
    @Default('') String festivalEmoji,
    @Default('') String note,

    /// Hard-closed: not accepting orders at all (overrides maxOrders).
    @Default(false) bool closed,
  }) = _CapacityDay;

  const CapacityDay._();

  factory CapacityDay.fromJson(Map<String, dynamic> json) =>
      _$CapacityDayFromJson(json);

  bool get isFull => bookedOrders >= maxOrders;
  int get remaining => (maxOrders - bookedOrders).clamp(0, 999999);
  double get utilisation =>
      maxOrders == 0 ? 0 : (bookedOrders / maxOrders).clamp(0.0, 1.0);
}
