import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';

class PremiumCarousel extends StatefulWidget {
  const PremiumCarousel({super.key});

  @override
  State<PremiumCarousel> createState() => _PremiumCarouselState();
}

class _PremiumCarouselState extends State<PremiumCarousel> {
  final PageController _pageController = PageController(viewportFraction: 0.92);
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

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
            "PREMIUM BENEFITS",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppColors.lineColor,
            ),
          ),
          WidgetDividers.titleDivider,
          SizedBox(
            height: 170,
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              children: [
                _buildSlideCard(
                  Icons.visibility,
                  "See Who Viewed You",
                  "Unlock profile viewers and see who searched your number.",
                ),
                _buildSlideCard(
                  Icons.local_offer,
                  "Unlimited Tag Lookups",
                  "Check tags on unknown numbers without daily limits.",
                ),
                _buildSlideCard(
                  Icons.verified_user,
                  "Priority Spam Shield",
                  "Faster spam updates to block scam calls automatically.",
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(3, (index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: index == _currentPage
                      ? AppColors.mainColor
                      : AppColors.unselectedColor,
                  shape: BoxShape.circle,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _buildSlideCard(IconData icon, String title, String description) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.darkElementBackgroundColor,
        borderRadius: BorderRadius.circular(16.0),
        border: Border.all(color: AppColors.lineColor, width: 1.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 36, color: AppColors.widgetColor),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.darkTextColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.darkTextColor,
            ),
          ),
        ],
      ),
    );
  }
}