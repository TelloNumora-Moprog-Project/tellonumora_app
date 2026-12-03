import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tellonumora_app/core/database.dart';

String normalizePhone(String raw) {
  final trimmed = raw.trim();
  final digits = trimmed.replaceAll(RegExp(r'\D'), '');
  if (digits.isEmpty) return '';
  return trimmed.startsWith('+') ? '+$digits' : digits;
}

final initialPhoneProvider = Provider<String>((ref) => '');
final initialNameProvider = Provider<String>((ref) => '');

class CurrentUserNotifier extends Notifier<String> {
  @override
  String build() => normalizePhone(ref.watch(initialPhoneProvider));

  Future<void> setPhone(String phone) async {
    final normalized = normalizePhone(phone);
    if (normalized.isNotEmpty) {
      state = normalized;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('saved_phone', normalized);
    }
  }

  Future<void> clearPhone() async {
    state = '';
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('saved_phone');
  }
}

final currentUserProvider = NotifierProvider<CurrentUserNotifier, String>(
  CurrentUserNotifier.new,
);

class CurrentUserNameNotifier extends Notifier<String> {
  @override
  String build() => ref.watch(initialNameProvider);

  Future<void> setName(String name) async {
    if (name.trim().isNotEmpty) {
      final trimmed = name.trim();
      state = trimmed;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('saved_name', trimmed);
    }
  }

  Future<void> clearName() async {
    state = '';
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('saved_name');
  }
}

final currentUserNameProvider =
    NotifierProvider<CurrentUserNameNotifier, String>(
      CurrentUserNameNotifier.new,
    );

final conversationsProvider = StreamProvider<List<Map<String, Object?>>>((
  ref,
) async* {
  final myPhone = ref.watch(currentUserProvider);
  final db = await ref.watch(databaseProvider.future);

  yield* db
      .watch(
        """SELECT * FROM messages
       WHERE sender = ? OR receiver = ?
       ORDER BY id DESC""",
        parameters: [myPhone, myPhone],
        triggerOnTables: ['messages'],
      )
      .map((resultSet) {
        final Map<String, Map<String, Object?>> latest = {};

        for (final row in resultSet) {
          final sender = row['sender'] as String;
          final receiver = row['receiver'] as String;
          final isMe = sender == myPhone;
          final peer = isMe ? receiver : sender;
          final isRead = (row['is_read'] as int? ?? 0) == 1;
          final senderRead = (row['sender_read'] as int? ?? 1) == 1;
          final unread = isMe ? !senderRead : !isRead;

          if (!latest.containsKey(peer)) {
            latest[peer] = {
              'peer': peer,
              'content': row['content'],
              'timestamp': row['timestamp'],
              'is_me': isMe,
              'is_unread': unread,
            };
          } else if (unread) {
            latest[peer]!['is_unread'] = true;
          }
        }

        return latest.values.toList();
      });
});

final chatMessagesProvider =
    StreamProvider.family<List<Map<String, Object?>>, String>((
      ref,
      peerPhone,
    ) async* {
      final myPhone = ref.watch(currentUserProvider);
      final peer = normalizePhone(peerPhone);
      final db = await ref.watch(databaseProvider.future);

      yield* db
          .watch(
            """SELECT * FROM messages
         WHERE (sender = ? AND receiver = ?)
            OR (sender = ? AND receiver = ?)
         ORDER BY id DESC""",
            parameters: [myPhone, peer, peer, myPhone],
            triggerOnTables: ['messages'],
          )
          .map((resultSet) => resultSet.toList());
    });

Future<void> sendMessage(
  WidgetRef ref,
  String receiverPhone,
  String content,
) async {
  final text = content.trim();
  final target = normalizePhone(receiverPhone);
  if (text.isEmpty || target.isEmpty) return;

  final myPhone = ref.read(currentUserProvider);
  final db = await ref.read(databaseProvider.future);

  await db.execute(
    """INSERT INTO messages (sender, receiver, content, timestamp, is_read, sender_read)
       VALUES (?, ?, ?, ?, 0, 1)""",
    [myPhone, target, text, DateTime.now().toIso8601String()],
  );
}

Future<void> markConversationRead(
  WidgetRef ref,
  String peerPhone,
  bool isRead,
) async {
  final myPhone = ref.read(currentUserProvider);
  final peer = normalizePhone(peerPhone);
  final db = await ref.read(databaseProvider.future);

  if (isRead) {
    await db.execute(
      "UPDATE messages SET is_read = 1 WHERE sender = ? AND receiver = ?",
      [peer, myPhone],
    );
    await db.execute(
      "UPDATE messages SET sender_read = 1 WHERE sender = ? AND receiver = ?",
      [myPhone, peer],
    );
    return;
  }

  final latest = await db.getAll(
    """SELECT id, sender FROM messages
       WHERE (sender = ? AND receiver = ?) OR (sender = ? AND receiver = ?)
       ORDER BY id DESC LIMIT 1""",
    [myPhone, peer, peer, myPhone],
  );
  if (latest.isEmpty) return;

  final col = latest.first['sender'] == myPhone ? 'sender_read' : 'is_read';
  await db.execute("UPDATE messages SET $col = 0 WHERE id = ?", [
    latest.first['id'],
  ]);
}
