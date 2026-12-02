import 'package:flutter/material.dart';

import '../app_accents.dart';

class WhoViewedProfileScreen extends StatelessWidget {
  const WhoViewedProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'WHO VIEWED MY PROFILE',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.widgetColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.lineColor, width: 1.5),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.remove_red_eye_outlined,
                  color: AppColors.lineColor,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    '14 people has seen your profile this week.',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.lineColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _buildViewerTile('Contact +62 813-xxxx-9012', 'Today, 10:45'),
          const SizedBox(height: 10),
          _buildViewerTile('Anonymous User', 'Yesterday, 18:20'),
          const SizedBox(height: 10),
          _buildViewerTile('Contact +62 857-xxxx-3341', '30 Nov 2026'),
        ],
      ),
    );
  }

  Widget _buildViewerTile(String title, String time) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.widgetColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.lineColor, width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.lineColor,
                child: Icon(Icons.person, color: Colors.black, size: 20),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.lineColor,
                ),
              ),
            ],
          ),
          Text(
            time,
            style: TextStyle(
              fontSize: 11,
              color: AppColors.lineColor.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }
}
