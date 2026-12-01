import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';
import '../widgets/profile_widgets/profile_avatar.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProfileAvatarHeader(),
          SizedBox(height: 20),
          TrustScoreSection(),
          SizedBox(height: 20),
          MyTagsSection(),
        ],
      ),
    );
  }
}

class TrustScoreSection extends StatelessWidget {
  const TrustScoreSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.widgetColor,
        border: Border.all(color: AppColors.lineColor, width: 1.5),
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: const Column(
        children: [
          Text(
            'Trust Score',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.lineColor,
            ),
          ),
          SizedBox(height: 8),
          Text(
            '92% - Trusted',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.mainColor,
            ),
          ),
        ],
      ),
    );
  }
}

class MyTagsSection extends StatelessWidget {
  const MyTagsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> tags = [
      'Randy Nicholas',
      'Mas Kurir',
      'Randy Untar',
      'Teman Kampus',
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'My Tags',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.lineColor,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: tags.map((tag) {
            return Chip(
              label: Text(
                tag,
                style: const TextStyle(color: AppColors.lineColor),
              ),
              backgroundColor: AppColors.widgetColor,
              side: const BorderSide(color: AppColors.lineColor),
            );
          }).toList(),
        ),
      ],
    );
  }
}