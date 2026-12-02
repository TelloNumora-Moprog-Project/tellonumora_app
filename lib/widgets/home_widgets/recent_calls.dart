import 'package:flutter/material.dart';

import '../../app_accents.dart';
import '../../screens/override_screens/call_history_screen.dart';

import 'package:tellonumora_app/screens/override_screens/profile_screen.dart';

import 'package:call_history/call_history.dart';
import 'package:intl/intl.dart';

class RecentCalls extends StatefulWidget {
  const RecentCalls({super.key});

  @override
  State<RecentCalls> createState() => _RecentCalls();
}

class _RecentCalls extends State<RecentCalls> {
  final CallHistory callHistory = CallHistory();

  List<CallRecord> recentCalls = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    getRecentCalls();
  }

  Future<void> getRecentCalls() async {
    try {
      final entries = await callHistory.getCallLogs(
        CallQueryOptions(limit: 3, offset: 0),
      );

      if (!mounted) return;

      setState(() {
        recentCalls = entries.take(3).toList();
        isLoading = false;
      });
    } catch (e) {
      debugPrint('Error retrieving recent calls: $e');

      if (!mounted) return;

      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: AppColors.widgetColor,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: AppColors.lineColor, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "RECENT CALLS",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppColors.lineColor,
            ),
          ),
          WidgetDividers.titleDivider,
          if (isLoading)
            const Padding(
              padding: EdgeInsets.all(16),
              child: CircularProgressIndicator(),
            )
          else if (recentCalls.isEmpty)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('No recent calls')
            )
          else
            ...recentCalls.map((entry) {
              final date = entry.timestamp != null
                  ? DateFormat('MMM dd').format(
                      DateTime.fromMillisecondsSinceEpoch(
                        entry.timestamp!,
                      ),
                    )
                  : 'Unknown date';

              final type = entry.type.toString().split('.').last;
              final formattedType =
                  type[0].toUpperCase() + type.substring(1);

              return _buildRecentCalls(
                context,
                entry.name ?? entry.number ?? 'Unknown',
                formattedType,
                date,
              );
            }),
          WidgetDividers.bottomDivider,
          SizedBox(
            width: double.infinity,
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: AppColors.buttonColor,
                foregroundColor: AppColors.buttonTextColor,
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
              ),
              child: Text("SHOW ALL CALLS"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CallHistoryScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentCalls(
    BuildContext context,
    String number,
    String type,
    String date,
  ) {
    IconData callIcon;
    Color iconColor;

    switch (type) {
      case "Incoming":
        callIcon = Icons.call_received;
        iconColor = AppColors.mainColor;
        break;

      case "Outgoing":
        callIcon = Icons.call_made;
        iconColor = AppColors.mainColor;
        break;

      case "Missed":
        callIcon = Icons.call_missed;
        iconColor = AppColors.dangerColor;
        break;

      case "Rejected":
        callIcon = Icons.call_end;
        iconColor = AppColors.dangerColor;
        break;

      case "Blocked":
        callIcon = Icons.block;
        iconColor = AppColors.dangerColor;
        break;

      case "Voicemail":
        callIcon = Icons.voicemail;
        iconColor = AppColors.mainColor;
        break;

      case "Spam Call":
        callIcon = Icons.warning_amber;
        iconColor = AppColors.dangerColor;
        break;

      default:
        callIcon = Icons.call;
        iconColor = AppColors.mainColor;
    }

    return Column(
      children: [
        OutlinedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          },
          style: OutlinedButton.styleFrom(
            backgroundColor: AppColors.buttonSecondaryColor,
            foregroundColor: AppColors.mainColor,
            side: const BorderSide(color: AppColors.lineColor, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32.0),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
          ),
          child: ListTile(
            visualDensity: const VisualDensity(vertical: -3),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 0,
            ),
            minVerticalPadding: 0,
            leading: Icon(
              Icons.account_circle_outlined,
              color: AppColors.mainColor,
              size: 32,
            ),
            title: Text(
              number,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
              ),
            ),
            subtitle: Row(
              children: [
                Icon(callIcon, size: 16, color: iconColor),
                SizedBox(width: 4),
                Text(type, style: TextStyle(color: iconColor)),
              ],
            ),
            trailing: Text(
              date,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
              ),
            ),
          ),
        ),
        WidgetDividers.divider,
      ],
    );
  }
}
