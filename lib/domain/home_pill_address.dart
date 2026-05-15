import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_pill_address.freezed.dart';
part 'home_pill_address.g.dart';

/// HomePillAddress — display fields for the location pill on the Home
/// top bar. Pure value type.
@freezed
abstract class HomePillAddress with _$HomePillAddress {
  const factory HomePillAddress({
    required String shortLine,
    required String longLine,
  }) = _HomePillAddress;

  factory HomePillAddress.fromJson(Map<String, dynamic> json) =>
      _$HomePillAddressFromJson(json);
}
