// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'earnings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EarningsPeriod _$EarningsPeriodFromJson(Map<String, dynamic> json) =>
    _EarningsPeriod(
      label: json['label'] as String,
      grossInr: (json['grossInr'] as num).toInt(),
      commissionInr: (json['commissionInr'] as num).toInt(),
      payoutInr: (json['payoutInr'] as num).toInt(),
      orderCount: (json['orderCount'] as num).toInt(),
    );

Map<String, dynamic> _$EarningsPeriodToJson(_EarningsPeriod instance) =>
    <String, dynamic>{
      'label': instance.label,
      'grossInr': instance.grossInr,
      'commissionInr': instance.commissionInr,
      'payoutInr': instance.payoutInr,
      'orderCount': instance.orderCount,
    };

_PayoutEntry _$PayoutEntryFromJson(Map<String, dynamic> json) => _PayoutEntry(
  id: json['id'] as String,
  amountInr: (json['amountInr'] as num).toInt(),
  status: $enumDecode(_$PayoutStatusEnumMap, json['status']),
  bankRef: json['bankRef'] as String,
  settledAt: DateTime.parse(json['settledAt'] as String),
  orderCount: (json['orderCount'] as num).toInt(),
);

Map<String, dynamic> _$PayoutEntryToJson(_PayoutEntry instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amountInr': instance.amountInr,
      'status': _$PayoutStatusEnumMap[instance.status]!,
      'bankRef': instance.bankRef,
      'settledAt': instance.settledAt.toIso8601String(),
      'orderCount': instance.orderCount,
    };

const _$PayoutStatusEnumMap = {
  PayoutStatus.pending: 'pending',
  PayoutStatus.settled: 'settled',
  PayoutStatus.failed: 'failed',
};

_EarningsOverview _$EarningsOverviewFromJson(Map<String, dynamic> json) =>
    _EarningsOverview(
      today: EarningsPeriod.fromJson(json['today'] as Map<String, dynamic>),
      week: EarningsPeriod.fromJson(json['week'] as Map<String, dynamic>),
      month: EarningsPeriod.fromJson(json['month'] as Map<String, dynamic>),
      year: EarningsPeriod.fromJson(json['year'] as Map<String, dynamic>),
      recentPayouts: (json['recentPayouts'] as List<dynamic>)
          .map((e) => PayoutEntry.fromJson(e as Map<String, dynamic>))
          .toList(),
      unsettledInr: (json['unsettledInr'] as num).toInt(),
    );

Map<String, dynamic> _$EarningsOverviewToJson(_EarningsOverview instance) =>
    <String, dynamic>{
      'today': instance.today,
      'week': instance.week,
      'month': instance.month,
      'year': instance.year,
      'recentPayouts': instance.recentPayouts,
      'unsettledInr': instance.unsettledInr,
    };
