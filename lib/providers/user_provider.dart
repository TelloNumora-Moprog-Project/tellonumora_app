import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/core/database.dart';
import 'package:tellonumora_app/providers/message_provider.dart';

String? validatePhoneInput(String raw) {
  if (normalizePhone(raw).isEmpty) {
    return 'Please enter your phone number to continue.';
  }
  return null;
}

Future<String?> findRegisteredName(WidgetRef ref, String normalizedPhone) async {
  final db = await ref.read(databaseProvider.future);
  final rows = await db.getAll(
    "SELECT name FROM users WHERE phone = ?",
    [normalizedPhone],
  );
  if (rows.isEmpty) return null;
  return rows.first['name'] as String;
}

Future<void> registerUser(
  WidgetRef ref,
  String normalizedPhone,
  String name,
) async {
  final db = await ref.read(databaseProvider.future);
  await db.execute(
    """INSERT OR IGNORE INTO users (phone, name, created_at)
       VALUES (?, ?, ?)""",
    [normalizedPhone, name.trim(), DateTime.now().toIso8601String()],
  );
}

final userNameProvider = StreamProvider.family<String?, String>((
  ref,
  phone,
) async* {
  final db = await ref.watch(databaseProvider.future);

  yield* db
      .watch(
        "SELECT name FROM users WHERE phone = ?",
        parameters: [phone],
        triggerOnTables: ['users'],
      )
      .map((rows) => rows.isEmpty ? null : rows.first['name'] as String);
});

final profilePictureProvider = StreamProvider.family<Uint8List?, String>((
  ref,
  phone,
) async* {
  final db = await ref.watch(databaseProvider.future);

  yield* db
      .watch(
        "SELECT profile_picture FROM users WHERE phone = ?",
        parameters: [phone],
        triggerOnTables: ['users'],
      )
      .map(
        (rows) =>
            rows.isEmpty ? null : rows.first['profile_picture'] as Uint8List?,
      );
});

Future<void> updateUserName(WidgetRef ref, String newName) async {
  final name = newName.trim();
  final phone = ref.read(currentUserProvider);
  if (name.isEmpty || phone.isEmpty) return;

  final db = await ref.read(databaseProvider.future);

  await registerUser(ref, phone, name);
  await db.execute("UPDATE users SET name = ? WHERE phone = ?", [name, phone]);
  await db.execute(
    "UPDATE app_reviews SET name = ? WHERE phone = ?",
    [name, phone],
  );
  await ref.read(currentUserNameProvider.notifier).setName(name);
}

Future<void> saveProfilePicture(WidgetRef ref, Uint8List? bytes) async {
  final phone = ref.read(currentUserProvider);
  if (phone.isEmpty) return;

  final name = ref.read(currentUserNameProvider);
  final db = await ref.read(databaseProvider.future);

  await registerUser(ref, phone, name.isNotEmpty ? name : phone);
  await db.execute(
    "UPDATE users SET profile_picture = ? WHERE phone = ?",
    [bytes, phone],
  );
}
