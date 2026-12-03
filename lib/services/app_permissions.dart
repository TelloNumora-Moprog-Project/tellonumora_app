import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

class AppPermissions {
  static Future<void>? _inFlight;

  static Future<void> ensureRequested() {
    return _inFlight ??= _request().whenComplete(() => _inFlight = null);
  }

  static Future<void> _request() async {
    try {
      final toAsk = <Permission>[];
      if (!await Permission.phone.isGranted) toAsk.add(Permission.phone);
      if (!await Permission.contacts.isGranted) toAsk.add(Permission.contacts);
      if (toAsk.isNotEmpty) await toAsk.request();
    } catch (e) {
      debugPrint('Permission request failed: $e');
    }
  }
}
