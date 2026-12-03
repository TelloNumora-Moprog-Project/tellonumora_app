import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/core/database.dart';
import 'package:tellonumora_app/providers/message_provider.dart';

final chatNotificationsProvider =
    StreamProvider<List<Map<String, Object?>>>((ref) async* {
      final myPhone = ref.watch(currentUserProvider);
      final db = await ref.watch(databaseProvider.future);

      yield* db
          .watch(
            """SELECT id, sender, content, timestamp, is_read FROM messages
               WHERE receiver = ?
               ORDER BY id DESC
               LIMIT 30""",
            parameters: [myPhone],
            triggerOnTables: ['messages'],
          )
          .map((resultSet) => resultSet.toList());
    });

final unreadChatCountProvider = Provider<int>((ref) {
  final notifications = ref.watch(chatNotificationsProvider).value ?? [];
  return notifications
      .where((row) => (row['is_read'] as int? ?? 0) == 0)
      .length;
});

String timeAgo(String timestamp) {
  final time = DateTime.tryParse(timestamp);
  if (time == null) return '';

  final diff = DateTime.now().difference(time);
  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
  if (diff.inHours < 24) {
    return '${diff.inHours} hour${diff.inHours == 1 ? '' : 's'} ago';
  }
  return '${diff.inDays} day${diff.inDays == 1 ? '' : 's'} ago';
}
