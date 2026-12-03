import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/core/database.dart';
import 'package:tellonumora_app/providers/message_provider.dart';

final reviewsProvider = StreamProvider<List<Map<String, Object?>>>((ref) async* {
  final db = await ref.watch(databaseProvider.future);

  yield* db
      .watch(
        "SELECT * FROM app_reviews ORDER BY created_at DESC, id DESC",
        triggerOnTables: ['app_reviews'],
      )
      .map((resultSet) => resultSet.toList());
});

Future<String?> addReview(WidgetRef ref, int rating, String text) async {
  final review = text.trim();
  final myPhone = ref.read(currentUserProvider);
  final myName = ref.read(currentUserNameProvider);

  if (rating < 1 || rating > 5) return 'Please select a star rating.';
  if (review.isEmpty) return 'Please write your review.';
  if (myPhone.isEmpty) return 'You need to be logged in to write a review.';

  final db = await ref.read(databaseProvider.future);
  await db.execute(
    """INSERT INTO app_reviews (phone, name, rating, review, created_at)
       VALUES (?, ?, ?, ?, ?)""",
    [
      myPhone,
      myName.isNotEmpty ? myName : myPhone,
      rating,
      review,
      DateTime.now().toIso8601String(),
    ],
  );
  return null;
}
