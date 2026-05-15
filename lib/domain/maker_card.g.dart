// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maker_card.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MakerCard _$MakerCardFromJson(Map<String, dynamic> json) => _MakerCard(
  id: json['id'] as String,
  name: json['name'] as String,
  owner: json['owner'] as String,
  locality: json['locality'] as String,
  distanceKm: (json['distanceKm'] as num).toDouble(),
  rating: (json['rating'] as num).toDouble(),
  reviews: (json['reviews'] as num).toInt(),
  speciality: json['speciality'] as String,
  leadTimeDays: (json['leadTimeDays'] as num).toInt(),
  bannerEmoji: json['bannerEmoji'] as String,
  bannerHex: json['bannerHex'] as String,
  verified: json['verified'] as bool,
  hygieneGrade: json['hygieneGrade'] as String? ?? 'A+',
  offerPct: (json['offerPct'] as num?)?.toInt(),
  offerLabel: json['offerLabel'] as String?,
  promoted: json['promoted'] as bool? ?? false,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$MakerCardToJson(_MakerCard instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'owner': instance.owner,
      'locality': instance.locality,
      'distanceKm': instance.distanceKm,
      'rating': instance.rating,
      'reviews': instance.reviews,
      'speciality': instance.speciality,
      'leadTimeDays': instance.leadTimeDays,
      'bannerEmoji': instance.bannerEmoji,
      'bannerHex': instance.bannerHex,
      'verified': instance.verified,
      'hygieneGrade': instance.hygieneGrade,
      'offerPct': instance.offerPct,
      'offerLabel': instance.offerLabel,
      'promoted': instance.promoted,
      'tags': instance.tags,
    };
