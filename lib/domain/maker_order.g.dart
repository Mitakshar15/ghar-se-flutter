// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maker_order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MakerOrder _$MakerOrderFromJson(Map<String, dynamic> json) => _MakerOrder(
  id: json['id'] as String,
  status: $enumDecode(_$MakerOrderStatusEnumMap, json['status']),
  buyerDisplayName: json['buyerDisplayName'] as String,
  buyerInitials: json['buyerInitials'] as String,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => CartLine.fromJson(e as Map<String, dynamic>))
      .toList(),
  address: Address.fromJson(json['address'] as Map<String, dynamic>),
  subtotalInr: (json['subtotalInr'] as num).toInt(),
  makerPayoutInr: (json['makerPayoutInr'] as num).toInt(),
  placedAt: DateTime.parse(json['placedAt'] as String),
  dueBy: DateTime.parse(json['dueBy'] as String),
  note: json['note'] as String?,
);

Map<String, dynamic> _$MakerOrderToJson(_MakerOrder instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': _$MakerOrderStatusEnumMap[instance.status]!,
      'buyerDisplayName': instance.buyerDisplayName,
      'buyerInitials': instance.buyerInitials,
      'lines': instance.lines,
      'address': instance.address,
      'subtotalInr': instance.subtotalInr,
      'makerPayoutInr': instance.makerPayoutInr,
      'placedAt': instance.placedAt.toIso8601String(),
      'dueBy': instance.dueBy.toIso8601String(),
      'note': instance.note,
    };

const _$MakerOrderStatusEnumMap = {
  MakerOrderStatus.newOrder: 'newOrder',
  MakerOrderStatus.accepted: 'accepted',
  MakerOrderStatus.preparing: 'preparing',
  MakerOrderStatus.ready: 'ready',
  MakerOrderStatus.pickedUp: 'pickedUp',
  MakerOrderStatus.completed: 'completed',
  MakerOrderStatus.rejected: 'rejected',
  MakerOrderStatus.cancelled: 'cancelled',
};
