import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:gharse_mobile/domain/address.dart';
import 'package:gharse_mobile/domain/cart_line.dart';

part 'maker_order.freezed.dart';
part 'maker_order.g.dart';

/// MakerOrderStatus — maker-facing lifecycle stages for the inbox queue.
enum MakerOrderStatus {
  newOrder,
  accepted,
  preparing,
  ready,
  pickedUp,
  completed,
  rejected,
  cancelled;

  bool get isOpen => switch (this) {
        MakerOrderStatus.newOrder ||
        MakerOrderStatus.accepted ||
        MakerOrderStatus.preparing ||
        MakerOrderStatus.ready =>
          true,
        MakerOrderStatus.pickedUp ||
        MakerOrderStatus.completed ||
        MakerOrderStatus.rejected ||
        MakerOrderStatus.cancelled =>
          false,
      };

  String get label => switch (this) {
        MakerOrderStatus.newOrder => 'New order',
        MakerOrderStatus.accepted => 'Accepted',
        MakerOrderStatus.preparing => 'Preparing',
        MakerOrderStatus.ready => 'Ready for pickup',
        MakerOrderStatus.pickedUp => 'Out for delivery',
        MakerOrderStatus.completed => 'Delivered',
        MakerOrderStatus.rejected => 'Rejected',
        MakerOrderStatus.cancelled => 'Cancelled',
      };
}

/// MakerOrder — what a maker sees when a buyer places an order with them.
///
/// **Privacy:** carries only the buyer's display name and initials.
/// Phone numbers are never exposed to makers (CLAUDE.md rule). Chat is
/// the channel; the address is needed for delivery but the maker
/// never sees the buyer's phone.
@freezed
abstract class MakerOrder with _$MakerOrder {
  const factory MakerOrder({
    required String id,
    required MakerOrderStatus status,
    required String buyerDisplayName,
    required String buyerInitials,
    required List<CartLine> lines,
    required Address address,
    required int subtotalInr,

    /// Subtotal minus 8% commission. Surfaces as "You'll earn".
    required int makerPayoutInr,

    required DateTime placedAt,
    required DateTime dueBy,
    String? note,
  }) = _MakerOrder;

  const MakerOrder._();

  factory MakerOrder.fromJson(Map<String, dynamic> json) =>
      _$MakerOrderFromJson(json);

  int get totalQuantity => lines.fold(0, (s, l) => s + l.quantity);
}
