import 'package:flutter/gestures.dart';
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

  static const List<Map<String, dynamic>> _slides = [
    {
      'title': 'See Who Viewed You',
      'description': 'Unlock profile viewers and know who just searched your number.',
      'icon': Icons.visibility,
    },
    {
      'title': 'Unlimited Tag Lookups',
      'description': 'Remove daily limits when checking tags.',
      'icon': Icons.local_offer,
    },
    {
      'title': 'Priority Spam Shield',
      'description': 'Faster spam database updates to block scam calls.',
      'icon': Icons.verified_user,
    },
  ];

  void _goToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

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
          const Text(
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
            child: ScrollConfiguration(
              behavior: const MaterialScrollBehavior().copyWith(
                dragDevices: {
                  PointerDeviceKind.touch,
                  PointerDeviceKind.mouse,
                  PointerDeviceKind.trackpad,
                },
              ),
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  final slide = _slides[index];
                  return GestureDetector(
                    onTap: () {
                      final target = index == _currentPage
                          ? (_currentPage + 1) % _slides.length
                          : index;
                      _goToPage(target);
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 6),
                      padding: const EdgeInsets.all(16.0),
                      decoration: BoxDecoration(
                        color: AppColors.darkElementBackgroundColor,
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(
                          color: AppColors.lineColor,
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            slide['icon'] as IconData,
                            size: 36,
                            color: AppColors.widgetColor,
                          ),
                          const SizedBox(height: 10),
                          Text(
                            slide['title'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: AppColors.darkTextColor,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            slide['description'] as String,
                            textAlign: TextAlign.center,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.darkTextColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_slides.length, (index) {
              final bool isActive = index == _currentPage;
              return GestureDetector(
                onTap: () => _goToPage(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: isActive ? 20 : 8,
                  decoration: BoxDecoration(
                    color: isActive
                        ? AppColors.mainColor
                        : AppColors.unselectedColor.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}