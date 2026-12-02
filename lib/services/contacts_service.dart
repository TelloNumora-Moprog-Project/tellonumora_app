import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

class ContactsService {
  static Future<List<Contact>>? _cachedFuture;

  static Future<List<Contact>> getContacts({bool forceRefresh = false}) {
    if (_cachedFuture == null || forceRefresh) {
      _cachedFuture = _loadContacts();
    }
    return _cachedFuture!;
  }

  static Future<List<Contact>> _loadContacts() async {
    PermissionStatus status = await Permission.contacts.status;
    if (!status.isGranted) {
      status = await Permission.contacts.request();
      if (!status.isGranted) {
        _cachedFuture = null;
        return [];
      }
    }

    try {
      return await FastContacts.getAllContacts();
    } catch (e) {
      debugPrint('Error fetching contacts: $e');
      _cachedFuture = null;
      return [];
    }
  }
}