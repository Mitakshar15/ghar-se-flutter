// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'review.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Review _$ReviewFromJson(Map<String, dynamic> json) => _Review(
  id: json['id'] as String,
  makerId: json['makerId'] as String,
  author: json['author'] as String,
  rating: (json['rating'] as num).toDouble(),
  body: json['body'] as String,
  daysAgo: (json['daysAgo'] as num).toInt(),
  helpfulCount: (json['helpfulCount'] as num?)?.toInt() ?? 0,
  itemReference: json['itemReference'] as String?,
);

Map<String, dynamic> _$ReviewToJson(_Review instance) => <String, dynamic>{
  'id': instance.id,
  'makerId': instance.makerId,
  'author': instance.author,
  'rating': instance.rating,
  'body': instance.body,
  'daysAgo': instance.daysAgo,
  'helpfulCount': instance.helpfulCount,
  'itemReference': instance.itemReference,
};
