// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Item _$ItemFromJson(Map<String, dynamic> json) => _Item(
  id: json['id'] as String,
  makerId: json['makerId'] as String,
  name: json['name'] as String,
  priceInr: (json['priceInr'] as num).toInt(),
  unitLabel: json['unitLabel'] as String,
  leadTimeDays: (json['leadTimeDays'] as num).toInt(),
  emoji: json['emoji'] as String,
  swatchHex: json['swatchHex'] as String,
  veg: json['veg'] as bool,
  soldThisMonth: (json['soldThisMonth'] as num?)?.toInt() ?? 0,
  paused: json['paused'] as bool? ?? false,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
);

Map<String, dynamic> _$ItemToJson(_Item instance) => <String, dynamic>{
  'id': instance.id,
  'makerId': instance.makerId,
  'name': instance.name,
  'priceInr': instance.priceInr,
  'unitLabel': instance.unitLabel,
  'leadTimeDays': instance.leadTimeDays,
  'emoji': instance.emoji,
  'swatchHex': instance.swatchHex,
  'veg': instance.veg,
  'soldThisMonth': instance.soldThisMonth,
  'paused': instance.paused,
  'tags': instance.tags,
};
