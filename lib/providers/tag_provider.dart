import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/core/database.dart';
import 'package:tellonumora_app/providers/message_provider.dart';

final tagsForPhoneProvider =
    StreamProvider.family<List<Map<String, Object?>>, String>((
      ref,
      targetPhone,
    ) async* {
      final db = await ref.watch(databaseProvider.future);

      yield* db
          .watch(
            """SELECT label, COUNT(*) AS count FROM tags
               WHERE target_phone = ?
               GROUP BY label
               ORDER BY count DESC, label ASC""",
            parameters: [targetPhone],
            triggerOnTables: ['tags'],
          )
          .map((resultSet) => resultSet.toList());
    });

final tagCountProvider = Provider.family<int, String>((ref, phone) {
  return ref
      .watch(tagsForPhoneProvider(phone))
      .when(
        data: (rows) =>
            rows.fold<int>(0, (sum, r) => sum + (r['count'] as int)),
        loading: () => 0,
        error: (e, s) => 0,
      );
});

Future<String?> addTag(WidgetRef ref, String targetPhone, String label) async {
  final myPhone = ref.read(currentUserProvider);
  final tag = label.trim().replaceFirst(RegExp(r'^#+'), '');
  final target = targetPhone.trim();

  if (tag.isEmpty) return 'Tag cannot be empty';
  if (target.isEmpty || myPhone.isEmpty) return 'Number is not valid';
  if (target == myPhone) return 'Cannot add tag to own number';

  final db = await ref.read(databaseProvider.future);
  await db.execute(
    """INSERT OR IGNORE INTO tags (target_phone, tagger_phone, label, created_at)
       VALUES (?, ?, ?, ?)""",
    [target, myPhone, tag, DateTime.now().toIso8601String()],
  );
  return null;
}
