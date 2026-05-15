import 'package:freezed_annotation/freezed_annotation.dart';

part 'maker_profile.freezed.dart';
part 'maker_profile.g.dart';

/// MakerProfile — full detail surface for a maker's profile screen.
///
/// Like `MakerCard` this is display-only: NO phone/email — buyers see
/// this post-login and we still don't want maker PII to leak.
@freezed
abstract class MakerProfile with _$MakerProfile {
  const factory MakerProfile({
    required String id,
    required String name,
    required String owner,
    required String bio,
    required String locality,
    required double distanceKm,
    required double rating,
    required int reviews,
    required int yearsActive,
    required String fssaiNumber,
    required String hygieneGrade,
    required String bannerEmoji,
    required String bannerHex,
    required bool verified,
    required int monthlyCapacity,
    required int leadTimeDays,
    @Default(false) bool acceptsCustomOrders,
    @Default(<String>[]) List<String> specialities,
    @Default(<String>[]) List<String> galleryEmojis,
  }) = _MakerProfile;

  factory MakerProfile.fromJson(Map<String, dynamic> json) =>
      _$MakerProfileFromJson(json);
}
