import 'package:freezed_annotation/freezed_annotation.dart';

part 'earnings.freezed.dart';
part 'earnings.g.dart';

/// EarningsPeriod — short summary card used on the dashboard.
@freezed
abstract class EarningsPeriod with _$EarningsPeriod {
  const factory EarningsPeriod({
    required String label,
    required int grossInr,
    required int commissionInr,
    required int payoutInr,
    required int orderCount,
  }) = _EarningsPeriod;

  factory EarningsPeriod.fromJson(Map<String, dynamic> json) =>
      _$EarningsPeriodFromJson(json);
}

/// PayoutStatus — bank-settlement state.
enum PayoutStatus { pending, settled, failed }

/// PayoutEntry — one bank settlement row.
@freezed
abstract class PayoutEntry with _$PayoutEntry {
  const factory PayoutEntry({
    required String id,
    required int amountInr,
    required PayoutStatus status,
    required String bankRef,
    required DateTime settledAt,
    required int orderCount,
  }) = _PayoutEntry;

  factory PayoutEntry.fromJson(Map<String, dynamic> json) =>
      _$PayoutEntryFromJson(json);
}

/// EarningsOverview — full bundle shown on the maker earnings screen.
@freezed
abstract class EarningsOverview with _$EarningsOverview {
  const factory EarningsOverview({
    required EarningsPeriod today,
    required EarningsPeriod week,
    required EarningsPeriod month,
    required EarningsPeriod year,
    required List<PayoutEntry> recentPayouts,

    /// What the platform still owes the maker (escrow held / pending).
    required int unsettledInr,
  }) = _EarningsOverview;

  factory EarningsOverview.fromJson(Map<String, dynamic> json) =>
      _$EarningsOverviewFromJson(json);
}
