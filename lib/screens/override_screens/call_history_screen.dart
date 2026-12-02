import 'package:flutter/material.dart';

import '../../widgets/build_widgets/call_history_widgets/call_item.dart';

import 'package:intl/intl.dart';
import 'package:call_history/call_history.dart';
import 'package:permission_handler/permission_handler.dart';

class CallHistoryScreen extends StatefulWidget {
  const CallHistoryScreen({super.key});

  @override
  State<CallHistoryScreen> createState() => _CallHistoryScreenState();
}

class _CallHistoryScreenState extends State<CallHistoryScreen> {
  final CallHistory callHistory = CallHistory();
  List<Map<String, String>> calls = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getCallLogs();
  }

  Future<void> getCallLogs() async {
    try {
      // Request phone permissions
      PermissionStatus permission = await Permission.phone.request();

      debugPrint('Phone permission status: $permission');

      if (!permission.isGranted) {
        debugPrint('Call log permission not granted');

        if (mounted) {
          setState(() {
            isLoading = false;
          });
        }

        return;
      }

      // Fetch call history
      final List<CallRecord> entries = await callHistory.getCallLogs(
        CallQueryOptions(limit: 100, offset: 0),
      );

      debugPrint('Retrieved ${entries.length} call records');

      final loadedCalls = entries.map((entry) {
        final type = entry.type.toString().split('.').last;

        final formattedType = type[0].toUpperCase() + type.substring(1);

        final date = entry.timestamp != null
            ? DateFormat('MMMM dd')
                  .format(DateTime.fromMillisecondsSinceEpoch(entry.timestamp!))
            : 'Unknown date';

        return {
          'number': entry.name ?? entry.number ?? 'Unknown',
          'type': formattedType,
          'date': date,
        };
      }).toList();

      if (!mounted) return;

      setState(() {
        calls = loadedCalls;
        isLoading = false;
      });
    } catch (e) {
      debugPrint('Error retrieving call logs: $e');

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Call History',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: isLoading
              ? const Center(child: CircularProgressIndicator())
              : calls.isEmpty
              ? const Center(child: Text('No call history found'))
              : ListView.builder(
                  itemCount: calls.length,
                  itemBuilder: (context, index) {
                    final call = calls[index];

                    return CallItem(
                      number: call['number']!,
                      type: call['type']!,
                      date: call['date']!,
                    );
                  },
                ),
        ),
      ),
    );
  }
}
