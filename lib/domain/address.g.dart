// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'address.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Address _$AddressFromJson(Map<String, dynamic> json) => _Address(
  id: json['id'] as String,
  label: json['label'] as String,
  line1: json['line1'] as String,
  city: json['city'] as String,
  pin: json['pin'] as String,
  line2: json['line2'] as String? ?? '',
  landmark: json['landmark'] as String? ?? '',
  lat: (json['lat'] as num?)?.toDouble(),
  lng: (json['lng'] as num?)?.toDouble(),
  iconName: json['iconName'] as String? ?? 'place',
);

Map<String, dynamic> _$AddressToJson(_Address instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'line1': instance.line1,
  'city': instance.city,
  'pin': instance.pin,
  'line2': instance.line2,
  'landmark': instance.landmark,
  'lat': instance.lat,
  'lng': instance.lng,
  'iconName': instance.iconName,
};
