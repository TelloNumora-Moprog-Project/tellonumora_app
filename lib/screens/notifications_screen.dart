import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_accents.dart';
import '../core/time_format.dart';
import '../providers/notification_provider.dart';
import '../providers/user_provider.dart';
import 'override_screens/chat_room_screen.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chats = ref.watch(chatNotificationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'NOTIFICATIONS',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: chats.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (items) {
          if (items.isEmpty) {
            return Center(
              child: Text(
                'No notifications yet.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.lineColor.withValues(alpha: 0.7),
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16.0),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) =>
                _ChatNotificationItem(notification: items[index]),
          );
        },
      ),
    );
  }
}

class _ChatNotificationItem extends ConsumerWidget {
  final ChatNotification notification;

  const _ChatNotificationItem({required this.notification});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(userNameProvider(notification.sender)).value;
    final who = name ?? notification.sender;
    final unread = notification.unreadCount;

    final title = unread > 1
        ? '$unread new messages from $who'
        : unread == 1
        ? 'New message from $who'
        : 'Message from $who';

    final meta = [
      if (name != null) notification.sender,
      formatTimeAgo(notification.lastTime),
    ].join(' • ');

    return _NotificationCard(
      title: title,
      subtitle: notification.lastMessage,
      meta: meta,
      icon: Icons.chat_bubble_outline,
      showUnreadDot: notification.isUnread,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatRoomScreen(phone: notification.sender),
          ),
        );
      },
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String meta;
  final IconData icon;
  final bool showUnreadDot;
  final VoidCallback? onTap;

  const _NotificationCard({
    required this.title,
    required this.subtitle,
    required this.meta,
    required this.icon,
    this.showUnreadDot = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.widgetColor,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.lineColor, width: 1.5),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.lineColor, size: 28),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.lineColor,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.lineColor.withValues(alpha: 0.8),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      meta,
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.lineColor.withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
              if (showUnreadDot)
                const Padding(
                  padding: EdgeInsets.only(left: 8, top: 4),
                  child: CircleAvatar(
                    radius: 5,
                    backgroundColor: Colors.redAccent,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
