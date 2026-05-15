// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) =>
    _AppNotification(
      id: json['id'] as String,
      kind: $enumDecode(_$NotificationKindEnumMap, json['kind']),
      title: json['title'] as String,
      body: json['body'] as String,
      sentAt: DateTime.parse(json['sentAt'] as String),
      read: json['read'] as bool? ?? false,
      emoji: json['emoji'] as String?,
      deepLink: json['deepLink'] as String?,
      actionLabel: json['actionLabel'] as String?,
    );

Map<String, dynamic> _$AppNotificationToJson(_AppNotification instance) =>
    <String, dynamic>{
      'id': instance.id,
      'kind': _$NotificationKindEnumMap[instance.kind]!,
      'title': instance.title,
      'body': instance.body,
      'sentAt': instance.sentAt.toIso8601String(),
      'read': instance.read,
      'emoji': instance.emoji,
      'deepLink': instance.deepLink,
      'actionLabel': instance.actionLabel,
    };

const _$NotificationKindEnumMap = {
  NotificationKind.orderUpdate: 'orderUpdate',
  NotificationKind.payment: 'payment',
  NotificationKind.festivalReminder: 'festivalReminder',
  NotificationKind.makerNews: 'makerNews',
  NotificationKind.plusPromo: 'plusPromo',
  NotificationKind.referral: 'referral',
  NotificationKind.system: 'system',
};
