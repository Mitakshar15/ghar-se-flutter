// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_line.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CartLine _$CartLineFromJson(Map<String, dynamic> json) => _CartLine(
  itemId: json['itemId'] as String,
  makerId: json['makerId'] as String,
  makerName: json['makerName'] as String,
  name: json['name'] as String,
  priceInr: (json['priceInr'] as num).toInt(),
  unitLabel: json['unitLabel'] as String,
  emoji: json['emoji'] as String,
  swatchHex: json['swatchHex'] as String,
  leadTimeDays: (json['leadTimeDays'] as num).toInt(),
  quantity: (json['quantity'] as num).toInt(),
);

Map<String, dynamic> _$CartLineToJson(_CartLine instance) => <String, dynamic>{
  'itemId': instance.itemId,
  'makerId': instance.makerId,
  'makerName': instance.makerName,
  'name': instance.name,
  'priceInr': instance.priceInr,
  'unitLabel': instance.unitLabel,
  'emoji': instance.emoji,
  'swatchHex': instance.swatchHex,
  'leadTimeDays': instance.leadTimeDays,
  'quantity': instance.quantity,
};
