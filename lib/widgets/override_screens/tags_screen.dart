import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';

class TagsScreen extends StatelessWidget {
  const TagsScreen({super.key});

  static const tagList = [
    'GOAT',
    'SIGMA',
    'Mr. Boring',
    'Hello',
    'Flutter',
    'Dart',
    'Doctor',
    'Engineer',
    'Developer',
    'Designer',
    'Artist',
    'Musician',
    'Athlete',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Your Tags',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: Wrap(
            spacing: 4,
            runSpacing: 0,
            children: tagList.map((tag) {
              return Chip(
                label: Text('#$tag'),
                side: const BorderSide(color: AppColors.lineColor, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                backgroundColor: AppColors.buttonSecondaryColor,
                labelStyle: const TextStyle(
                  color: AppColors.mainColor,
                  fontWeight: FontWeight.bold,
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
