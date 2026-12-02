import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tellonumora_app/core/database.dart';

final initialPhoneProvider = Provider<String>((ref) => '');
final initialNameProvider = Provider<String>((ref) => '');

class CurrentUserNotifier extends Notifier<String> {
  @override
  String build() => ref.watch(initialPhoneProvider);

  Future<void> setPhone(String phone) async {
    if (phone.trim().isNotEmpty) {
      final trimmed = phone.trim();
      state = trimmed;
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('saved_phone', trimmed);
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
          final peer = sender == myPhone ? receiver : sender;

          latest.putIfAbsent(
            peer,
            () => {
              'peer': peer,
              'content': row['content'],
              'timestamp': row['timestamp'],
              'is_me': sender == myPhone,
            },
          );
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
      final db = await ref.watch(databaseProvider.future);

      yield* db
          .watch(
            """SELECT * FROM messages
         WHERE (sender = ? AND receiver = ?)
            OR (sender = ? AND receiver = ?)
         ORDER BY id DESC""",
            parameters: [myPhone, peerPhone, peerPhone, myPhone],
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
  if (text.isEmpty || receiverPhone.trim().isEmpty) return;

  final myPhone = ref.read(currentUserProvider);
  final db = await ref.read(databaseProvider.future);

  await db.execute(
    "INSERT INTO messages (sender, receiver, content, timestamp) VALUES (?, ?, ?, ?)",
    [myPhone, receiverPhone.trim(), text, DateTime.now().toIso8601String()],
  );
}
