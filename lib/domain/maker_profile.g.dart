// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maker_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MakerProfile _$MakerProfileFromJson(Map<String, dynamic> json) =>
    _MakerProfile(
      id: json['id'] as String,
      name: json['name'] as String,
      owner: json['owner'] as String,
      bio: json['bio'] as String,
      locality: json['locality'] as String,
      distanceKm: (json['distanceKm'] as num).toDouble(),
      rating: (json['rating'] as num).toDouble(),
      reviews: (json['reviews'] as num).toInt(),
      yearsActive: (json['yearsActive'] as num).toInt(),
      fssaiNumber: json['fssaiNumber'] as String,
      hygieneGrade: json['hygieneGrade'] as String,
      bannerEmoji: json['bannerEmoji'] as String,
      bannerHex: json['bannerHex'] as String,
      verified: json['verified'] as bool,
      monthlyCapacity: (json['monthlyCapacity'] as num).toInt(),
      leadTimeDays: (json['leadTimeDays'] as num).toInt(),
      acceptsCustomOrders: json['acceptsCustomOrders'] as bool? ?? false,
      specialities:
          (json['specialities'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      galleryEmojis:
          (json['galleryEmojis'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
    );

Map<String, dynamic> _$MakerProfileToJson(_MakerProfile instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'owner': instance.owner,
      'bio': instance.bio,
      'locality': instance.locality,
      'distanceKm': instance.distanceKm,
      'rating': instance.rating,
      'reviews': instance.reviews,
      'yearsActive': instance.yearsActive,
      'fssaiNumber': instance.fssaiNumber,
      'hygieneGrade': instance.hygieneGrade,
      'bannerEmoji': instance.bannerEmoji,
      'bannerHex': instance.bannerHex,
      'verified': instance.verified,
      'monthlyCapacity': instance.monthlyCapacity,
      'leadTimeDays': instance.leadTimeDays,
      'acceptsCustomOrders': instance.acceptsCustomOrders,
      'specialities': instance.specialities,
      'galleryEmojis': instance.galleryEmojis,
    };
