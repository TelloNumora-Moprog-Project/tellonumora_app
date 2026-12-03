import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/core/database.dart';
import 'package:tellonumora_app/providers/message_provider.dart';

class ChatNotification {
  final String sender;
  final String lastMessage;
  final DateTime lastTime;
  final int unreadCount;

  const ChatNotification({
    required this.sender,
    required this.lastMessage,
    required this.lastTime,
    required this.unreadCount,
  });

  bool get isUnread => unreadCount > 0;
}

final chatNotificationsProvider = StreamProvider<List<ChatNotification>>((
  ref,
) async* {
  final myPhone = ref.watch(currentUserProvider);
  final db = await ref.watch(databaseProvider.future);

  yield* db
      .watch(
        """SELECT sender, content, timestamp, is_read FROM messages
           WHERE receiver = ? AND sender != ?
           ORDER BY id DESC""",
        parameters: [myPhone, myPhone],
        triggerOnTables: ['messages'],
      )
      .map((rows) {
        final latest = <String, Map<String, Object?>>{};
        final unread = <String, int>{};

        for (final row in rows) {
          final sender = row['sender'] as String;
          latest.putIfAbsent(sender, () => Map<String, Object?>.from(row));
          if ((row['is_read'] as int? ?? 0) == 0) {
            unread[sender] = (unread[sender] ?? 0) + 1;
          }
        }

        return latest.entries
            .map(
              (e) => ChatNotification(
                sender: e.key,
                lastMessage: e.value['content'] as String,
                lastTime: DateTime.parse(e.value['timestamp'] as String),
                unreadCount: unread[e.key] ?? 0,
              ),
            )
            .toList();
      });
});

final hasUnreadNotificationsProvider = Provider<bool>((ref) {
  return ref
      .watch(chatNotificationsProvider)
      .when(
        data: (items) => items.any((n) => n.isUnread),
        loading: () => false,
        error: (e, s) => false,
      );
});
