import 'package:freezed_annotation/freezed_annotation.dart';

part 'maker.freezed.dart';
part 'maker.g.dart';

/// Maker — operational domain type for a home-cook on Ghar Se.
///
/// Carries phone + email — this is the *authenticated user's* record,
/// shown only to themselves. Buyer-side maker rendering uses
/// `MakerCard` / `MakerProfile` which deliberately exclude PII.
@freezed
abstract class Maker with _$Maker {
  const factory Maker({
    required String id,
    required String name,
    required String owner,
    required String initials,
    required String phone,
    required String email,
    required String location,
    required double rating,
    required int reviews,
    required int yearsActive,
    required bool verified,
  }) = _Maker;

  factory Maker.fromJson(Map<String, dynamic> json) => _$MakerFromJson(json);
}
