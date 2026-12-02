import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/screens/override_screens/contact_screen.dart';

class HomeSearch extends StatelessWidget {
  const HomeSearch({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: const TextStyle(color: AppColors.mainColor),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.widgetColor,
        hoverColor: AppColors.widgetColor,
        hintText: "Search...",
        hintStyle: const TextStyle(color: AppColors.hintTextColor),
        prefixIcon: const Icon(Icons.search, color: AppColors.mainColor),
        suffixIcon: IconButton(
          icon: const Icon(
            Icons.contact_phone_outlined,
            color: AppColors.mainColor,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ContactScreen()),
            );
          },
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20.0),
          borderSide: const BorderSide(color: AppColors.lineColor, width: 1.5),
        ),
        // Active / Focused border
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20.0),
          borderSide: const BorderSide(color: AppColors.lineColor, width: 2.0),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 16,
        ),
      ),
    );
  }
}
