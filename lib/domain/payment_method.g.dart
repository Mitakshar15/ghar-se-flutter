// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_method.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentMethod _$PaymentMethodFromJson(Map<String, dynamic> json) =>
    _PaymentMethod(
      id: json['id'] as String,
      kind: $enumDecode(_$PaymentMethodKindEnumMap, json['kind']),
      displayName: json['displayName'] as String,
      subtitle: json['subtitle'] as String? ?? '',
      lastFour: json['lastFour'] as String? ?? '',
      isDefault: json['isDefault'] as bool? ?? false,
    );

Map<String, dynamic> _$PaymentMethodToJson(_PaymentMethod instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': _$PaymentMethodKindEnumMap[instance.kind]!,
      'displayName': instance.displayName,
      'subtitle': instance.subtitle,
      'lastFour': instance.lastFour,
      'isDefault': instance.isDefault,
    };

const _$PaymentMethodKindEnumMap = {
  PaymentMethodKind.upi: 'upi',
  PaymentMethodKind.card: 'card',
  PaymentMethodKind.netBanking: 'netBanking',
  PaymentMethodKind.wallet: 'wallet',
  PaymentMethodKind.cod: 'cod',
};
