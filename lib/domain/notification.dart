import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification.freezed.dart';
part 'notification.g.dart';

/// NotificationKind — categorises a notification so the UI can pick an
/// icon, accent colour, and routing target without parsing the title.
enum NotificationKind {
  orderUpdate,
  payment,
  festivalReminder,
  makerNews,
  plusPromo,
  referral,
  system,
}

/// AppNotification — one row in the buyer/maker notifications inbox.
///
/// Named `AppNotification` (not `Notification`) so it doesn't clash with
/// `flutter/widgets`' `Notification` event class.
@freezed
abstract class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required NotificationKind kind,
    required String title,
    required String body,
    required DateTime sentAt,
    @Default(false) bool read,

    /// Emoji shown in the avatar circle (e.g. '🥟' for an order update
    /// about karanji). Falls back to a kind-based icon when null.
    String? emoji,

    /// Route to push when the row is tapped (e.g.
    /// `/orders/GS1042/tracking`). Null = no deep link.
    String? deepLink,

    /// Short CTA label rendered as a button on the right side
    /// ("Track", "Rate now", "Open"). Null hides the button.
    String? actionLabel,
  }) = _AppNotification;

  factory AppNotification.fromJson(Map<String, dynamic> json) =>
      _$AppNotificationFromJson(json);
}
