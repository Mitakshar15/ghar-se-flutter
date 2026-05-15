// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Order _$OrderFromJson(Map<String, dynamic> json) => _Order(
  id: json['id'] as String,
  status: $enumDecode(_$OrderStatusEnumMap, json['status']),
  escrow: $enumDecode(_$EscrowStateEnumMap, json['escrow']),
  makerId: json['makerId'] as String,
  makerName: json['makerName'] as String,
  lines: (json['lines'] as List<dynamic>)
      .map((e) => CartLine.fromJson(e as Map<String, dynamic>))
      .toList(),
  address: Address.fromJson(json['address'] as Map<String, dynamic>),
  subtotalInr: (json['subtotalInr'] as num).toInt(),
  platformFeeInr: (json['platformFeeInr'] as num).toInt(),
  totalInr: (json['totalInr'] as num).toInt(),
  placedAt: DateTime.parse(json['placedAt'] as String),
  etaDate: DateTime.parse(json['etaDate'] as String),
  deliveredAt: json['deliveredAt'] == null
      ? null
      : DateTime.parse(json['deliveredAt'] as String),
  rated: json['rated'] as bool? ?? false,
);

Map<String, dynamic> _$OrderToJson(_Order instance) => <String, dynamic>{
  'id': instance.id,
  'status': _$OrderStatusEnumMap[instance.status]!,
  'escrow': _$EscrowStateEnumMap[instance.escrow]!,
  'makerId': instance.makerId,
  'makerName': instance.makerName,
  'lines': instance.lines,
  'address': instance.address,
  'subtotalInr': instance.subtotalInr,
  'platformFeeInr': instance.platformFeeInr,
  'totalInr': instance.totalInr,
  'placedAt': instance.placedAt.toIso8601String(),
  'etaDate': instance.etaDate.toIso8601String(),
  'deliveredAt': instance.deliveredAt?.toIso8601String(),
  'rated': instance.rated,
};

const _$OrderStatusEnumMap = {
  OrderStatus.placed: 'placed',
  OrderStatus.confirmed: 'confirmed',
  OrderStatus.preparing: 'preparing',
  OrderStatus.outForDelivery: 'outForDelivery',
  OrderStatus.delivered: 'delivered',
  OrderStatus.cancelled: 'cancelled',
  OrderStatus.refunded: 'refunded',
};

const _$EscrowStateEnumMap = {
  EscrowState.held: 'held',
  EscrowState.releasedToMaker: 'releasedToMaker',
  EscrowState.refundedToBuyer: 'refundedToBuyer',
};
