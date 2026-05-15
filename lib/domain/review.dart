import 'package:freezed_annotation/freezed_annotation.dart';

part 'review.freezed.dart';
part 'review.g.dart';

/// Review — a single buyer review of a maker.
@freezed
abstract class Review with _$Review {
  const factory Review({
    required String id,
    required String makerId,
    required String author,
    required double rating,
    required String body,
    required int daysAgo,
    @Default(0) int helpfulCount,

    /// Optional: which item this review was about.
    String? itemReference,
  }) = _Review;

  factory Review.fromJson(Map<String, dynamic> json) =>
      _$ReviewFromJson(json);
}
