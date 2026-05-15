// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'festival.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Festival _$FestivalFromJson(Map<String, dynamic> json) => _Festival(
  id: json['id'] as String,
  name: json['name'] as String,
  date: DateTime.parse(json['date'] as String),
  emoji: json['emoji'] as String,
  itemCount: (json['itemCount'] as num).toInt(),
  kickerHex: json['kickerHex'] as String?,
);

Map<String, dynamic> _$FestivalToJson(_Festival instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'date': instance.date.toIso8601String(),
  'emoji': instance.emoji,
  'itemCount': instance.itemCount,
  'kickerHex': instance.kickerHex,
};
