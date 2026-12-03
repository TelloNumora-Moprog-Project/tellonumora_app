import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqlite_async/sqlite3.dart';
import 'package:sqlite_async/sqlite_async.dart';

final databaseProvider = FutureProvider<Database>(
  (ref) async {
    final db = Database();
    await db.init();
    return db;
  }
);

class Database {
  late SqliteDatabase _db;

  final _migrations = SqliteMigrations()
    ..add(
      SqliteMigration(1, (tx) async {
        await tx.execute(""" CREATE TABLE IF NOT EXISTS phone_numbers (
          phone_number INTEGER PRIMARY KEY, 
          tags TEXT NOT NULL, 
          is_spam BOOLEAN NOT NULL
        )""");
        await tx.execute(""" CREATE TABLE IF NOT EXISTS accounts (
          phone_number INTEGER PRIMARY KEY, 
          username TEXT NOT NULL,
          password TEXT NOT NULL
        )""");
      }),
    )
    ..add(
      SqliteMigration(2, (tx) async {
        await tx.execute(""" CREATE TABLE IF NOT EXISTS messages (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          sender TEXT NOT NULL,
          receiver TEXT NOT NULL,
          content TEXT NOT NULL,
          timestamp TEXT NOT NULL
        )""");
      }),
    )
    ..add(
      SqliteMigration(3, (tx) async {
        await tx.execute(
          "ALTER TABLE messages ADD COLUMN is_read INTEGER NOT NULL DEFAULT 0",
        );
        await tx.execute(
          "ALTER TABLE messages ADD COLUMN sender_read INTEGER NOT NULL DEFAULT 1",
        );
      }),
    )
    ..add(
      SqliteMigration(4, (tx) async {
        await tx.execute("""CREATE TABLE IF NOT EXISTS tags (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          target_phone TEXT NOT NULL,
          tagger_phone TEXT NOT NULL,
          label TEXT NOT NULL,
          created_at TEXT NOT NULL,
          UNIQUE(target_phone, tagger_phone, label)
        )""");
        await tx.execute(
          "CREATE INDEX IF NOT EXISTS idx_tags_target ON tags(target_phone)",
        );
      }),
    )
    ..add(
      SqliteMigration(5, (tx) async {
        await tx.execute("""CREATE TABLE IF NOT EXISTS users (
          phone TEXT PRIMARY KEY,
          name TEXT NOT NULL,
          created_at TEXT NOT NULL
        )""");
        await tx.execute("""CREATE TABLE IF NOT EXISTS app_reviews (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          phone TEXT NOT NULL DEFAULT '',
          name TEXT NOT NULL,
          rating INTEGER NOT NULL,
          review TEXT NOT NULL,
          created_at TEXT NOT NULL
        )""");
      }),
    )
    ..add(
      SqliteMigration(6, (tx) async {
        await tx.execute("ALTER TABLE users ADD COLUMN profile_picture BLOB");
        await tx.execute("DELETE FROM app_reviews WHERE phone = ''");
      }),
    )
    ..add(
      SqliteMigration(7, (tx) async {
        String strip(String col) => "REPLACE(REPLACE($col, ' ', ''), '-', '')";
        const legacy = "LIKE '+62 %'";

        await tx.execute(
          "UPDATE messages SET sender = ${strip('sender')} WHERE sender $legacy",
        );
        await tx.execute(
          "UPDATE messages SET receiver = ${strip('receiver')} WHERE receiver $legacy",
        );
        await tx.execute(
          "UPDATE OR IGNORE users SET phone = ${strip('phone')} WHERE phone $legacy",
        );
        await tx.execute(
          "UPDATE app_reviews SET phone = ${strip('phone')} WHERE phone $legacy",
        );
        await tx.execute(
          "UPDATE OR IGNORE tags SET target_phone = ${strip('target_phone')} WHERE target_phone $legacy",
        );
        await tx.execute(
          "UPDATE OR IGNORE tags SET tagger_phone = ${strip('tagger_phone')} WHERE tagger_phone $legacy",
        );
      }),
    );

  Future<void> init() async {
    final dir = await getApplicationSupportDirectory();
    final path = join(dir.path, 'app.db');

    _db = SqliteDatabase(path: path);
    await _migrations.migrate(_db);
  }

  void close() async {
    await _db.close();
  }

  Future<dynamic> execute(String sql,
      [List<Object?> parameters = const []]) async {
    return _db.execute(sql, parameters);
  }

  Future<dynamic> get(String sql, [List<Object?> parameters = const []]) async {
    return _db.get(sql, parameters);
  }

  Future<dynamic> getAll(String sql,
      [List<Object?> parameters = const []]) async {
    return _db.getAll(sql, parameters);
  }

  Future<dynamic> writeTransaction(callback) async {
    await _db.writeTransaction(callback);
  }

  Stream<ResultSet> watch(
    String sql, {
    List<Object?> parameters = const [],
    Duration throttle = const Duration(milliseconds: 30),
    Iterable<String>? triggerOnTables,
  }) {
    return _db.watch(
      sql,
      parameters: parameters,
      throttle: throttle,
      triggerOnTables: triggerOnTables,
    );
  }

}
