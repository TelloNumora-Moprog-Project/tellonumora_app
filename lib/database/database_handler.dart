import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHandler {
  static Future<Database>? db;

  static Future<Database> openAppDatabase() async {
    var path = join(await getDatabasesPath(), 'app.db');
    return openDatabase(
      path, 
      version: 1, 
      onCreate: (db, version) async {
        await db.query(
          'CREATE TABLE phone_numbers (phone_number INTEGER PRIMARY KEY, tags STRING NOT NULL, is_spam BOOLEAN NOT NULL)'
        );
      }
    );
  }

  static Future<Database> get getDatabase {
    db ??= openAppDatabase();

    return db!;
  }

}
