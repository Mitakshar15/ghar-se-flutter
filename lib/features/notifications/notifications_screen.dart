import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/routes.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/notifications_repository.dart';
import 'package:gharse_mobile/domain/notification.dart';
import 'package:gharse_mobile/widgets/feedback/skeleton.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

/// NotificationsScreen — buyer + maker inbox.
///
/// Sectioned by relative time (Today / Yesterday / This week / Earlier).
/// Tap a row → marks it read + navigates to the deep link. Swipe-left
/// to dismiss. Mark-all-read action lives in the app bar.
class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(notificationsProvider);
    final unread = ref.watch(unreadNotificationsCountProvider);

    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: GsColors.ink),
          onPressed: () => context.canPop()
              ? context.pop()
              : context.go(GsRoutes.home),
        ),
        title: Row(
          children: [
            const Text(
              'Notifications',
              style: TextStyle(
                color: GsColors.ink,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            if (unread > 0) ...[
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: GsColors.saffron,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '$unread NEW',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (unread > 0)
            TextButton(
              onPressed: () async {
                await ref
                    .read(notificationsRepositoryProvider)
                    .markAllRead();
                ref.invalidate(notificationsProvider);
              },
              style: TextButton.styleFrom(
                foregroundColor: GsColors.saffron,
                textStyle: const TextStyle(
                    fontSize: 12, fontWeight: FontWeight.w900),
              ),
              child: const Text('MARK ALL READ'),
            ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: GsColors.line, height: 1, thickness: 1),
        ),
      ),
      body: list.when(
        loading: () => const _LoadingState(),
        error: (e, _) => _ErrorState(error: e, onRetry: () {
          ref.invalidate(notificationsProvider);
        }),
        data: (items) {
          if (items.isEmpty) return const _EmptyState();
          return RefreshIndicator(
            color: GsColors.green,
            onRefresh: () async {
              ref.invalidate(notificationsProvider);
              await ref.read(notificationsProvider.future);
            },
            child: _NotificationsList(items: items),
          );
        },
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Body — grouped list
// ───────────────────────────────────────────────────────────────────────────

class _NotificationsList extends ConsumerWidget {
  const _NotificationsList({required this.items});
  final List<AppNotification> items;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final groups = _group(items);
    return ListView(
      padding: const EdgeInsets.only(top: 4, bottom: 32),
      children: [
        for (final entry in groups.entries) ...[
          _SectionLabel(label: entry.key),
          for (final n in entry.value)
            _NotificationTile(
              key: ValueKey(n.id),
              notification: n,
              onTap: () async {
                if (!n.read) {
                  await ref
                      .read(notificationsRepositoryProvider)
                      .markRead(n.id);
                  ref.invalidate(notificationsProvider);
                }
                if (!context.mounted) return;
                final link = n.deepLink;
                if (link != null && link.isNotEmpty) {
                  unawaited(context.push(link));
                }
              },
              onDismiss: () async {
                await ref
                    .read(notificationsRepositoryProvider)
                    .dismiss(n.id);
                ref.invalidate(notificationsProvider);
              },
            ),
        ],
      ],
    );
  }

  /// Buckets notifications into Today / Yesterday / This week / Earlier
  /// while preserving the already-sorted (most-recent-first) order.
  Map<String, List<AppNotification>> _group(List<AppNotification> all) {
    final today = DateTime.now();
    final startOfToday = DateTime(today.year, today.month, today.day);
    final startOfYesterday = startOfToday.subtract(const Duration(days: 1));
    final startOfWeek = startOfToday.subtract(const Duration(days: 7));

    final out = <String, List<AppNotification>>{
      'Today': [],
      'Yesterday': [],
      'This week': [],
      'Earlier': [],
    };
    for (final n in all) {
      if (n.sentAt.isAfter(startOfToday)) {
        out['Today']!.add(n);
      } else if (n.sentAt.isAfter(startOfYesterday)) {
        out['Yesterday']!.add(n);
      } else if (n.sentAt.isAfter(startOfWeek)) {
        out['This week']!.add(n);
      } else {
        out['Earlier']!.add(n);
      }
    }
    out.removeWhere((_, v) => v.isEmpty);
    return out;
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, GsSpacing.md, GsSpacing.lg, GsSpacing.sm),
      child: Text(
        label.toUpperCase(),
        style: const TextStyle(
          color: GsColors.ink2,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Tile
// ───────────────────────────────────────────────────────────────────────────

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({
    required this.notification,
    required this.onTap,
    required this.onDismiss,
    super.key,
  });
  final AppNotification notification;
  final VoidCallback onTap;
  final Future<void> Function() onDismiss;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey('dismiss-${notification.id}'),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismiss(),
      background: Container(
        color: GsColors.dangerLight,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: GsSpacing.lg),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.delete_outline, color: GsColors.danger, size: 20),
            SizedBox(width: 4),
            Text(
              'Dismiss',
              style: TextStyle(
                color: GsColors.danger,
                fontWeight: FontWeight.w900,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(
            horizontal: GsSpacing.lg, vertical: 4),
        decoration: BoxDecoration(
          color: notification.read
              ? GsColors.canvas
              : GsColors.saffronLight.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(GsRadius.lg),
          border: Border.all(
            color: notification.read ? GsColors.line : GsColors.saffron,
            width: 1.5,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(GsRadius.lg),
          child: InkWell(
            borderRadius: BorderRadius.circular(GsRadius.lg),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(GsSpacing.md),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Avatar(notification: notification),
                  const SizedBox(width: GsSpacing.md),
                  Expanded(child: _Body(notification: notification)),
                  if (!notification.read)
                    Container(
                      width: 8,
                      height: 8,
                      margin: const EdgeInsets.only(top: 6, left: 6),
                      decoration: const BoxDecoration(
                        color: GsColors.saffron,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.notification});
  final AppNotification notification;

  @override
  Widget build(BuildContext context) {
    final emoji = notification.emoji ?? _fallbackEmoji(notification.kind);
    final tint = _kindTint(notification.kind);
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(GsRadius.md),
      ),
      alignment: Alignment.center,
      child: Text(emoji, style: const TextStyle(fontSize: 22)),
    );
  }

  static String _fallbackEmoji(NotificationKind k) => switch (k) {
        NotificationKind.orderUpdate => '📦',
        NotificationKind.payment => '💸',
        NotificationKind.festivalReminder => '🪔',
        NotificationKind.makerNews => '🍳',
        NotificationKind.plusPromo => '✨',
        NotificationKind.referral => '🤝',
        NotificationKind.system => '🔔',
      };

  static Color _kindTint(NotificationKind k) => switch (k) {
        NotificationKind.orderUpdate => GsColors.green,
        NotificationKind.payment => GsColors.veg,
        NotificationKind.festivalReminder => GsColors.saffron,
        NotificationKind.makerNews => GsColors.brassDark,
        NotificationKind.plusPromo => GsColors.brass,
        NotificationKind.referral => GsColors.greenMid,
        NotificationKind.system => GsColors.ink3,
      };
}

class _Body extends StatelessWidget {
  const _Body({required this.notification});
  final AppNotification notification;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          notification.title,
          style: TextStyle(
            color: GsColors.ink,
            fontSize: GsType.md,
            fontWeight:
                notification.read ? FontWeight.w800 : FontWeight.w900,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          notification.body,
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: GsColors.ink2,
            fontSize: GsType.sm,
            height: 1.4,
          ),
        ),
        const SizedBox(height: GsSpacing.sm),
        Row(
          children: [
            Text(
              _relativeTime(notification.sentAt),
              style: const TextStyle(
                color: GsColors.ink3,
                fontSize: GsType.xs,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Spacer(),
            if (notification.actionLabel != null)
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: GsColors.green,
                  borderRadius: BorderRadius.circular(GsRadius.md),
                ),
                child: Text(
                  notification.actionLabel!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  /// "2h ago" / "yesterday" / "3 days ago" / formatted date for older.
  static String _relativeTime(DateTime when) {
    final diff = DateTime.now().difference(when);
    if (diff.inMinutes < 1) return 'just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays == 1) return 'yesterday';
    if (diff.inDays < 7) return '${diff.inDays} days ago';
    return DateFormat('d MMM').format(when);
  }
}

// ───────────────────────────────────────────────────────────────────────────
// States
// ───────────────────────────────────────────────────────────────────────────

class _LoadingState extends StatelessWidget {
  const _LoadingState();
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: GsSpacing.md),
      itemCount: 5,
      itemBuilder: (_, _) => const SkeletonCard(height: 92),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(GsSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: GsColors.greenLight,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.notifications_none,
                  size: 36, color: GsColors.green),
            ),
            const SizedBox(height: GsSpacing.lg),
            const Text(
              "You're all caught up",
              style: TextStyle(
                color: GsColors.ink,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Order updates, festival reminders and offers will land here.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: GsColors.ink2,
                fontSize: GsType.sm,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.error, required this.onRetry});
  final Object error;
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(GsSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off, size: 48, color: GsColors.ink3),
            const SizedBox(height: GsSpacing.md),
            const Text(
              "Couldn't load notifications",
              style: TextStyle(
                color: GsColors.ink,
                fontSize: 18,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              error.toString(),
              textAlign: TextAlign.center,
              style:
                  const TextStyle(color: GsColors.ink2, fontSize: GsType.sm),
            ),
            const SizedBox(height: GsSpacing.md),
            FilledButton(
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                backgroundColor: GsColors.green,
                minimumSize: const Size(160, GsSpacing.primaryTap),
              ),
              child: const Text('Try again'),
            ),
          ],
        ),
      ),
    );
  }
}
