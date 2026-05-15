import 'package:freezed_annotation/freezed_annotation.dart';

part 'hamper.freezed.dart';
part 'hamper.g.dart';

/// Hamper — a curated bundle from one or more makers.
@freezed
abstract class Hamper with _$Hamper {
  const factory Hamper({
    required String id,
    required String name,
    required int priceInr,
    required int itemCount,
    required int makerCount,
    required String emoji,
    required String swatchHex,

    /// Strike-through price for showing a discount; null when no offer.
    int? oldPriceInr,

    /// Short marketing tag — "Bestseller", "Festival Special", etc.
    String? tag,
  }) = _Hamper;

  const Hamper._();

  factory Hamper.fromJson(Map<String, dynamic> json) =>
      _$HamperFromJson(json);

  /// Discount percentage, rounded down. Null when there's no oldPrice.
  int? get discountPct {
    final old = oldPriceInr;
    if (old == null || old <= priceInr) return null;
    return (((old - priceInr) / old) * 100).floor();
  }
}
