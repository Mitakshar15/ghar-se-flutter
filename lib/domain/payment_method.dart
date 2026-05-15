import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_method.freezed.dart';
part 'payment_method.g.dart';

/// PaymentMethodKind — the rail used to charge the buyer.
enum PaymentMethodKind {
  upi,
  card,
  netBanking,
  wallet,
  cod;

  String get label => switch (this) {
        PaymentMethodKind.upi => 'UPI',
        PaymentMethodKind.card => 'Card',
        PaymentMethodKind.netBanking => 'Net banking',
        PaymentMethodKind.wallet => 'Wallet',
        PaymentMethodKind.cod => 'Cash on delivery',
      };

  String get iconName => switch (this) {
        PaymentMethodKind.upi => 'qr_code',
        PaymentMethodKind.card => 'credit_card',
        PaymentMethodKind.netBanking => 'account_balance',
        PaymentMethodKind.wallet => 'account_balance_wallet',
        PaymentMethodKind.cod => 'payments',
      };
}

/// PaymentMethod — a configured payment option saved against the buyer.
///
/// We never persist raw card numbers; the `lastFour` field plus a
/// server-vaulted token would be the production approach.
@freezed
abstract class PaymentMethod with _$PaymentMethod {
  const factory PaymentMethod({
    required String id,
    required PaymentMethodKind kind,

    /// "Sushma's GPay" / "HDFC Debit ••• 4521" — what we render in the row.
    required String displayName,

    /// Optional helper line below the display name.
    @Default('') String subtitle,

    /// Masked card tail; empty for UPI/COD/etc.
    @Default('') String lastFour,

    @Default(false) bool isDefault,
  }) = _PaymentMethod;

  factory PaymentMethod.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodFromJson(json);
}
