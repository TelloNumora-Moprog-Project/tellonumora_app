import 'package:flutter/material.dart';

import '../../app_accents.dart';
import '../override_widgets/call_history_screen.dart';

const titleDivider = Divider(height: 24, thickness: 1, color: AppColors.lineColor);
const divider = Divider(height: 2, thickness: 0, color: Colors.transparent);
const bottomDivider = Divider(
  height: 10,
  thickness: 0,
  color: Colors.transparent,
);

class RecentCalls extends StatefulWidget {
  const RecentCalls({super.key});

  @override
  State<RecentCalls> createState() => _RecentCalls();
}

class _RecentCalls extends State<RecentCalls> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 320.0,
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
          titleDivider,
          Calls(),
          divider,
          Calls(),
          divider,
          Calls(),
          bottomDivider,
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
}

class Calls extends StatelessWidget {
  const Calls({super.key});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {},
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColors.buttonSecondaryColor,
        foregroundColor: AppColors.mainColor,
        side: const BorderSide(color: AppColors.lineColor, width: 1.5),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.0),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("188 (2)", style: TextStyle(fontWeight: FontWeight.bold)),
              Text("Rejected Call"),
            ],
          ),
          Text("October 30", style: TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
