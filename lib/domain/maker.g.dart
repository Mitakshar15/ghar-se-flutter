// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maker.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Maker _$MakerFromJson(Map<String, dynamic> json) => _Maker(
  id: json['id'] as String,
  name: json['name'] as String,
  owner: json['owner'] as String,
  initials: json['initials'] as String,
  phone: json['phone'] as String,
  email: json['email'] as String,
  location: json['location'] as String,
  rating: (json['rating'] as num).toDouble(),
  reviews: (json['reviews'] as num).toInt(),
  yearsActive: (json['yearsActive'] as num).toInt(),
  verified: json['verified'] as bool,
);

Map<String, dynamic> _$MakerToJson(_Maker instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'owner': instance.owner,
  'initials': instance.initials,
  'phone': instance.phone,
  'email': instance.email,
  'location': instance.location,
  'rating': instance.rating,
  'reviews': instance.reviews,
  'yearsActive': instance.yearsActive,
  'verified': instance.verified,
};
