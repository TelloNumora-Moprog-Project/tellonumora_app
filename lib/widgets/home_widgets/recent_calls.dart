import 'package:flutter/material.dart';

import '../../app_accents.dart';
import '../override_widgets/call_history_screen.dart';

class RecentCalls extends StatefulWidget {
  const RecentCalls({super.key});

  @override
  State<RecentCalls> createState() => _RecentCalls();
}

class _RecentCalls extends State<RecentCalls> {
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
          _buildRecentCalls("123-456-7890", "Incoming Call", "Today"),
          _buildRecentCalls("987-654-3210", "Missed Call", "Yesterday"),
          _buildRecentCalls("555-555-5555", "Outgoing Call", "2 days ago"),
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

  Widget _buildRecentCalls(String number, String callType, String date) {
    IconData callIcon;
    Color iconColor;

    switch (callType) {
      case "Incoming Call":
        callIcon = Icons.call_received;
        iconColor = AppColors.mainColor;
        break;

      case "Missed Call":
        callIcon = Icons.call_missed;
        iconColor = AppColors.mainColor;
        break;

      case "Outgoing Call":
        callIcon = Icons.call_made;
        iconColor = AppColors.mainColor;
        break;

      default:
        callIcon = Icons.call;
        iconColor = AppColors.mainColor;
    }

    return Column(
      children: [
        OutlinedButton(
          onPressed: () {},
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
                Text(
                  callType,
                  style: TextStyle(color: AppColors.mainColor),
                ),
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
