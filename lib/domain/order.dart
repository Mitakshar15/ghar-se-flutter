import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gharse_mobile/domain/address.dart';
import 'package:gharse_mobile/domain/cart_line.dart';

part 'order.freezed.dart';
part 'order.g.dart';

/// OrderStatus — buyer-facing lifecycle stages.
enum OrderStatus {
  placed,
  confirmed,
  preparing,
  outForDelivery,
  delivered,
  cancelled,
  refunded;

  bool get isActive => switch (this) {
        OrderStatus.placed ||
        OrderStatus.confirmed ||
        OrderStatus.preparing ||
        OrderStatus.outForDelivery =>
          true,
        OrderStatus.delivered ||
        OrderStatus.cancelled ||
        OrderStatus.refunded =>
          false,
      };

  bool get isDelivered => this == OrderStatus.delivered;

  String get label => switch (this) {
        OrderStatus.placed => 'Order placed',
        OrderStatus.confirmed => 'Confirmed by maker',
        OrderStatus.preparing => 'Cooking now',
        OrderStatus.outForDelivery => 'On its way',
        OrderStatus.delivered => 'Delivered',
        OrderStatus.cancelled => 'Cancelled',
        OrderStatus.refunded => 'Refunded',
      };
}

/// EscrowState — buyer-trust indicator independent of order status.
enum EscrowState {
  held,
  releasedToMaker,
  refundedToBuyer;

  String get label => switch (this) {
        EscrowState.held => 'Payment held in escrow',
        EscrowState.releasedToMaker => 'Released to maker',
        EscrowState.refundedToBuyer => 'Refunded to buyer',
      };
}

/// Order — a placed cart, post-checkout. The `lines` are denormalised
/// snapshots from the cart at placement; we never re-read price from
/// the live item catalogue. Once placed, the buyer's total is locked.
@freezed
abstract class Order with _$Order {
  const factory Order({
    required String id,
    required OrderStatus status,
    required EscrowState escrow,

    /// Single-maker order. Multi-maker carts split server-side.
    required String makerId,
    required String makerName,

    required List<CartLine> lines,
    required Address address,
    required int subtotalInr,
    required int platformFeeInr,
    required int totalInr,
    required DateTime placedAt,
    required DateTime etaDate,
    DateTime? deliveredAt,
    @Default(false) bool rated,
  }) = _Order;

  const Order._();

  factory Order.fromJson(Map<String, dynamic> json) => _$OrderFromJson(json);

  int get totalQuantity => lines.fold(0, (s, l) => s + l.quantity);
}
