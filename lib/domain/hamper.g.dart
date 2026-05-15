// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hamper.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Hamper _$HamperFromJson(Map<String, dynamic> json) => _Hamper(
  id: json['id'] as String,
  name: json['name'] as String,
  priceInr: (json['priceInr'] as num).toInt(),
  itemCount: (json['itemCount'] as num).toInt(),
  makerCount: (json['makerCount'] as num).toInt(),
  emoji: json['emoji'] as String,
  swatchHex: json['swatchHex'] as String,
  oldPriceInr: (json['oldPriceInr'] as num?)?.toInt(),
  tag: json['tag'] as String?,
);

Map<String, dynamic> _$HamperToJson(_Hamper instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'priceInr': instance.priceInr,
  'itemCount': instance.itemCount,
  'makerCount': instance.makerCount,
  'emoji': instance.emoji,
  'swatchHex': instance.swatchHex,
  'oldPriceInr': instance.oldPriceInr,
  'tag': instance.tag,
};
