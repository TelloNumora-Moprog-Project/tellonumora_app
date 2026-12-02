import 'package:call_history/call_history.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

class CallHistoryService {
  static final CallHistory _callHistory = CallHistory();
  static Future<List<CallRecord>>? _cachedFuture;

  static Future<List<CallRecord>> getCallLogs({bool forceRefresh = false}) {
    if (_cachedFuture == null || forceRefresh) {
      _cachedFuture = _loadCallLogs();
    }
    return _cachedFuture!;
  }

  static Future<List<CallRecord>> _loadCallLogs() async {
    PermissionStatus status = await Permission.phone.status;
    if (!status.isGranted) {
      status = await Permission.phone.request();
      if (!status.isGranted) {
        debugPrint('Call log permission not granted: $status');
        _cachedFuture = null;
        return [];
      }
    }

    try {
      final entries = await _callHistory.getCallLogs(
        CallQueryOptions(limit: 100, offset: 0),
      );
      debugPrint('Retrieved ${entries.length} call records');
      return entries;
    } catch (e) {
      debugPrint('Error retrieving call logs: $e');
      _cachedFuture = null;
      return [];
    }
  }
}