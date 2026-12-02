import 'package:flutter/material.dart';
import '../app_accents.dart';

class RatingsReviewsScreen extends StatelessWidget {
  const RatingsReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Ratings and Reviews'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.lineColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.widgetColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.lineColor, width: 1.5),
              ),
              child: Column(
                children: [
                  const Text(
                    '4.9',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: AppColors.lineColor,
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (index) => const Icon(
                        Icons.star_rounded,
                        color: Colors.amber,
                        size: 24,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Berdasarkan 128 Reviews',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.lineColor.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildReviewCard(
              name: 'Natanael Gunawan',
              rating: 5,
              review: 'Sangat membantu untuk menghindari scam!',
              date: '28 Nov 2026',
            ),
            const SizedBox(height: 12),
            _buildReviewCard(
              name: 'Moses Marvian',
              rating: 3,
              review: 'Tampilan aplikasi sangat rapi tapi fiturnya jelek!',
              date: '15 Nov 2026',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewCard({
    required String name,
    required int rating,
    required String review,
    required String date,
  }) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.widgetColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.lineColor, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.lineColor,
                ),
              ),
              Text(
                date,
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.lineColor.withOpacity(0.5),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: List.generate(
              rating,
              (index) => const Icon(
                Icons.star_rounded,
                color: Colors.amber,
                size: 16,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            review,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.lineColor.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }
}