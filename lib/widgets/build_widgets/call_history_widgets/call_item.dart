import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/screens/override_screens/profile_screen.dart';

// Widget untuk satu baris riwayat panggilan
class CallItem extends StatelessWidget {
  final String number;
  final String type;
  final String date;

  const CallItem({
    super.key,
    required this.number,
    required this.type,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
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
            title: Text(
              number,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
              ),
            ),
            leading: Icon(
              Icons.account_circle_outlined,
              color: AppColors.mainColor,
              size: 32,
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
