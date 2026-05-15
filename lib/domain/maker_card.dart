import 'package:freezed_annotation/freezed_annotation.dart';

part 'maker_card.freezed.dart';
part 'maker_card.g.dart';

/// MakerCard — display-only summary of a maker as it appears in browse,
/// search and home-feed cards.
///
/// **Deliberately omits phone & email.** Those live on `Maker` for the
/// authenticated user only. The buyer-facing feed must never carry PII —
/// see the CLAUDE.md rule on cross-side contact info.
@freezed
abstract class MakerCard with _$MakerCard {
  const factory MakerCard({
    required String id,
    required String name,
    required String owner,
    required String locality,
    required double distanceKm,
    required double rating,
    required int reviews,

    /// One-line speciality blurb shown under the maker name.
    required String speciality,

    /// Display-only lead-time hint. Real lead times live on each Item.
    required int leadTimeDays,

    required String bannerEmoji,
    required String bannerHex,
    required bool verified,
    @Default('A+') String hygieneGrade,

    /// Offer percentage on the maker's flagship items.
    int? offerPct,

    /// Optional offer copy paired with [offerPct] — e.g. "on festival orders".
    String? offerLabel,

    @Default(false) bool promoted,
    @Default(<String>[]) List<String> tags,
  }) = _MakerCard;

  factory MakerCard.fromJson(Map<String, dynamic> json) =>
      _$MakerCardFromJson(json);
}
