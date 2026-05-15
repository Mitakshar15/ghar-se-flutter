import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/content/business/terms.dart';
import 'package:gharse_mobile/domain/cart_line.dart';
import 'package:gharse_mobile/domain/item.dart';

/// CartState — list of lines + derived totals.
///
/// Lives in-memory for Phase 3. Phase 4 will persist to shared_preferences
/// (non-secret, so SharedPreferences is fine) so a kill-and-relaunch keeps
/// the cart. We never persist tokens or PII here — only display-safe item
/// fields plus quantities.
class CartState {
  const CartState({this.lines = const <CartLine>[]});
  final List<CartLine> lines;

  bool get isEmpty => lines.isEmpty;
  int get totalQuantity => lines.fold(0, (s, l) => s + l.quantity);
  int get subtotalInr => lines.fold(0, (s, l) => s + l.lineTotal);

  /// Platform fee — flat ₹10 per order (paid by buyer, see CLAUDE.md).
  int get platformFeeInr => lines.isEmpty ? 0 : BusinessTerms.platformFeeInr;

  int get totalInr => subtotalInr + platformFeeInr;

  /// Lines grouped by maker, preserving insertion order.
  Map<String, List<CartLine>> get linesByMaker {
    final out = <String, List<CartLine>>{};
    for (final l in lines) {
      out.putIfAbsent(l.makerId, () => []).add(l);
    }
    return out;
  }

  CartLine? lineFor(String itemId) {
    for (final l in lines) {
      if (l.itemId == itemId) return l;
    }
    return null;
  }
}

class CartController extends Notifier<CartState> {
  @override
  CartState build() => const CartState();

  /// Add an [item] to the cart. Maker fields are denormalised onto the
  /// line so the cart never needs to fetch the maker again at render
  /// time. If the line exists, bump its quantity by [quantity].
  void add({
    required Item item,
    required String makerId,
    required String makerName,
    int quantity = 1,
  }) {
    if (quantity <= 0) return;
    final existing = state.lineFor(item.id);
    if (existing != null) {
      _replace(
        existing.copyWith(quantity: existing.quantity + quantity),
      );
      return;
    }
    state = CartState(
      lines: [
        ...state.lines,
        CartLine(
          itemId: item.id,
          makerId: makerId,
          makerName: makerName,
          name: item.name,
          priceInr: item.priceInr,
          unitLabel: item.unitLabel,
          emoji: item.emoji,
          swatchHex: item.swatchHex,
          leadTimeDays: item.leadTimeDays,
          quantity: quantity,
        ),
      ],
    );
  }

  /// Set a line's quantity. Pass 0 to remove the line.
  void setQuantity(String itemId, int quantity) {
    final existing = state.lineFor(itemId);
    if (existing == null) return;
    if (quantity <= 0) {
      remove(itemId);
      return;
    }
    _replace(existing.copyWith(quantity: quantity));
  }

  void remove(String itemId) {
    state = CartState(
      lines: state.lines.where((l) => l.itemId != itemId).toList(),
    );
  }

  void clear() => state = const CartState();

  void _replace(CartLine line) {
    state = CartState(
      lines: state.lines
          .map((l) => l.itemId == line.itemId ? line : l)
          .toList(),
    );
  }
}

final cartControllerProvider =
    NotifierProvider<CartController, CartState>(CartController.new);
