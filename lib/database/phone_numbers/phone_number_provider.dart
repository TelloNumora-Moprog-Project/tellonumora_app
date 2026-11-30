import 'dart:convert';

import 'package:sqflite/sqflite.dart';
import 'package:tellonumora_app/database/database_handler.dart';
import 'package:tellonumora_app/database/phone_numbers/phone_number.dart';

class PhoneNumberProvider {
  Future<void> insert(PhoneNumber phoneNumber) async {
    Future<Database> futureDB = DatabaseHandler.getDatabase;
    Database db = await futureDB;

    await db.insert('phone_numbers', {
      'phone_number': phoneNumber.phoneNumber,
      'tags': jsonEncode(phoneNumber.tags),
      'is_spam': phoneNumber.isSpam
    });
  }
}