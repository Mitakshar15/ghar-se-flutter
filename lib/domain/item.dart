import 'package:freezed_annotation/freezed_annotation.dart';

part 'item.freezed.dart';
part 'item.g.dart';

/// Item — a single dish or product a maker offers.
///
/// Prices are stored as plain integer rupees. UI formats with
/// `utils/format.dart#formatRupees`.
@freezed
abstract class Item with _$Item {
  const factory Item({
    required String id,
    required String makerId,
    required String name,

    /// Display price in rupees. Discounts apply at cart, not here.
    required int priceInr,

    /// "per piece", "/ 250g", "/ kg", "per jar".
    required String unitLabel,

    /// Days the maker needs to prepare this after order.
    required int leadTimeDays,

    /// Emoji placeholder until real food photography lands.
    required String emoji,

    /// Background swatch for the emoji card. Hex without leading `#`.
    required String swatchHex,

    required bool veg,
    @Default(0) int soldThisMonth,
    @Default(false) bool paused,
    @Default(<String>[]) List<String> tags,
  }) = _Item;

  factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
}
