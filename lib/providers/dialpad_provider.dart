import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:tellonumora_app/services/contacts_service.dart';

final dialedNumberProvider = StateProvider<String>((ref) => '');

final dialpadContactsProvider = FutureProvider<List<Contact>>((ref) async {
  try {
    return await ContactsService.getContacts();
  } catch (e) {
    return [];
  }
});
