import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/screens/override_screens/profile_screen.dart';

// Widget untuk satu baris riwayat panggilan
class SearchedItem extends StatelessWidget {
  final String number;
  final String name;

  const SearchedItem({super.key, required this.number, required this.name});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        WidgetDividers.divider,
        OutlinedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProfileScreen(name: name, number: number),
              ),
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
              name,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
              ),
            ),
            leading: CircleAvatar(
              backgroundColor: AppColors.mainColor,
              child: Text(name[0], style: const TextStyle(color: Colors.white)),
            ),
            subtitle: Row(
              children: [
                Text(number, style: TextStyle(color: AppColors.mainColor)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
