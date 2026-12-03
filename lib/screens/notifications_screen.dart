import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_accents.dart';
import 'package:tellonumora_app/providers/notification_provider.dart';
import 'package:tellonumora_app/screens/override_screens/chat_room_screen.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chats = ref.watch(chatNotificationsProvider).value ?? [];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'NOTIFICATIONS',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionTitle('Messages'),
          if (chats.isEmpty) ...[
            _buildNotificationItem(
              title: 'No new messages',
              subtitle: 'Messages sent to you will appear here.',
              time: '',
              icon: Icons.chat_bubble_outline,
            ),
            const SizedBox(height: 12),
          ],
          for (final chat in chats) ...[
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ChatRoomScreen(phone: chat['sender'] as String),
                  ),
                );
              },
              child: _buildNotificationItem(
                title: 'New message from ${chat['sender']}',
                subtitle: chat['content'] as String,
                time: timeAgo(chat['timestamp'] as String),
                icon: (chat['is_read'] as int? ?? 0) == 0
                    ? Icons.mark_chat_unread_outlined
                    : Icons.chat_bubble_outline,
                isUnread: (chat['is_read'] as int? ?? 0) == 0,
              ),
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 8),
          _buildSectionTitle('Other'),
          _buildNotificationItem(
            title: 'Account Security',
            subtitle: 'Spam protection feature has been successfully enabled.',
            time: '2 hours ago',
            icon: Icons.shield_outlined,
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            title: 'Tag Update',
            subtitle: 'Someone added a new tag to your number.',
            time: '1 day ago',
            icon: Icons.label_outline,
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            title: 'Spam Warning',
            subtitle: 'Call from +62 812-xxxx detected as spam.',
            time: '3 days ago',
            icon: Icons.warning_amber_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({
    required String title,
    required String subtitle,
    required String time,
    required IconData icon,
    bool isUnread = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.widgetColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.lineColor,
          width: isUnread ? 2.5 : 1.5,
        ),
      ),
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
                  style: const TextStyle(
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
                    color: AppColors.lineColor.withOpacity(0.8),
                  ),
                ),
                if (time.isNotEmpty) const SizedBox(height: 8),
                if (time.isNotEmpty)
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.lineColor.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
          if (isUnread)
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                color: Colors.redAccent,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.lineColor,
        ),
      ),
    );
  }
}
