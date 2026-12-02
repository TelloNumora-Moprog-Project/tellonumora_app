import 'package:flutter/material.dart';
import '../app_accents.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.lineColor,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildNotificationItem(
            title: 'Keamanan Akun',
            subtitle: 'Fitur perlindungan spam berhasil diaktifkan.',
            time: '2 jam yang lalu',
            icon: Icons.shield_outlined,
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            title: 'Pembaruan Tag',
            subtitle: 'Seseorang menambahkan tag baru pada nomor Anda.',
            time: '1 hari yang lalu',
            icon: Icons.label_outline,
          ),
          const SizedBox(height: 12),
          _buildNotificationItem(
            title: 'Peringatan Spam',
            subtitle: 'Panggilan dari +62 812-xxxx terdeteksi spam.',
            time: '3 hari yang lalu',
            icon: Icons.warning_amber_rounded,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({
    required String title,
    required String subtitle,
    required String time,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.widgetColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.lineColor, width: 1.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.lineColor, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.lineColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.lineColor.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  time,
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.lineColor.withOpacity(0.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}