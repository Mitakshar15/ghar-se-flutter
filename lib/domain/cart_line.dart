import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_line.freezed.dart';
part 'cart_line.g.dart';

/// CartLine — one quantity-bearing entry in the buyer's cart.
///
/// Denormalised: we keep the item's display fields (name/price/emoji)
/// alongside the IDs so the cart shows correctly even if the backend
/// changes the item's price between add and checkout. The server
/// re-validates pricing at checkout; the UI never trusts client totals.
@freezed
abstract class CartLine with _$CartLine {
  const factory CartLine({
    required String itemId,
    required String makerId,
    required String makerName,
    required String name,
    required int priceInr,
    required String unitLabel,
    required String emoji,
    required String swatchHex,
    required int leadTimeDays,
    required int quantity,
  }) = _CartLine;

  const CartLine._();

  factory CartLine.fromJson(Map<String, dynamic> json) =>
      _$CartLineFromJson(json);

  int get lineTotal => priceInr * quantity;
}
