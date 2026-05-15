// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'capacity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CapacityDay _$CapacityDayFromJson(Map<String, dynamic> json) => _CapacityDay(
  date: DateTime.parse(json['date'] as String),
  maxOrders: (json['maxOrders'] as num).toInt(),
  bookedOrders: (json['bookedOrders'] as num).toInt(),
  festivalId: json['festivalId'] as String?,
  festivalEmoji: json['festivalEmoji'] as String? ?? '',
  note: json['note'] as String? ?? '',
  closed: json['closed'] as bool? ?? false,
);

Map<String, dynamic> _$CapacityDayToJson(_CapacityDay instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'maxOrders': instance.maxOrders,
      'bookedOrders': instance.bookedOrders,
      'festivalId': instance.festivalId,
      'festivalEmoji': instance.festivalEmoji,
      'note': instance.note,
      'closed': instance.closed,
    };
