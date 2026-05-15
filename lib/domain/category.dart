import 'package:freezed_annotation/freezed_annotation.dart';

part 'category.freezed.dart';
part 'category.g.dart';

/// Category — top-level browse facet. Shown as a coloured chip on the
/// Home feed and as the heading on `/browse/:slug`.
@freezed
abstract class Category with _$Category {
  const factory Category({
    required String slug,
    required String label,
    required String emoji,
    required String swatchHex,
  }) = _Category;

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}
