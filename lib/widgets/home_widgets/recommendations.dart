import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/screens/override_screens/recommended_screen.dart';
import 'package:tellonumora_app/screens/override_screens/profile_screen.dart';

class Recommendations extends StatelessWidget {
  const Recommendations({super.key});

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
            "RECOMMENDED CONTACTS",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppColors.lineColor,
            ),
          ),
          WidgetDividers.titleDivider,
          _buildRecommendedContact(context, "John Doe", "123-456-7890"),
          _buildRecommendedContact(context, "Jane Smith", "987-654-3210"),
          _buildRecommendedContact(context, "Alice Johnson", "555-555-5555"),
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
              child: Text("SHOW ALL RECOMMENDED CONTACTS"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RecommendedScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendedContact(
    BuildContext context,
    String contactName,
    String contactNumber,
  ) {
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
            leading: CircleAvatar(
              backgroundColor: AppColors.mainColor,
              child: Text(
                contactName[0],
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(
              contactName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
              ),
            ),
            subtitle: Text(
              contactNumber,
              style: const TextStyle(color: AppColors.mainColor),
            ),
          ),
        ),
        WidgetDividers.divider,
      ],
    );
  }
}
