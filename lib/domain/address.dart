import 'package:freezed_annotation/freezed_annotation.dart';

part 'address.freezed.dart';
part 'address.g.dart';

/// Address — a saved delivery destination.
@freezed
abstract class Address with _$Address {
  const factory Address({
    required String id,

    /// Short label users picked — "Home", "Mom's place", "Office".
    required String label,

    /// House / flat / shop number + street.
    required String line1,

    required String city,

    /// 6-digit postal index number.
    required String pin,

    /// Area / sub-locality / colony.
    @Default('') String line2,

    @Default('') String landmark,

    double? lat,
    double? lng,

    /// Material icon hint — 'home', 'work', 'heart', 'place'.
    @Default('place') String iconName,
  }) = _Address;

  const Address._();

  factory Address.fromJson(Map<String, dynamic> json) =>
      _$AddressFromJson(json);

  String get oneLine {
    final parts = <String>[
      line1,
      if (line2.isNotEmpty) line2,
      city,
      pin,
    ];
    return parts.join(', ');
  }
}
