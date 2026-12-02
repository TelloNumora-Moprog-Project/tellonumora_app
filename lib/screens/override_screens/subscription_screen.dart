import 'package:flutter/material.dart';
import 'package:tellonumora_app/widgets/premium_widgets/profile_blur.dart';
import 'package:tellonumora_app/widgets/premium_widgets/premium_carousel.dart';

class SubscriptionScreen extends StatelessWidget {
  final bool showProfileBlur;
  final bool showPlans;

  const SubscriptionScreen({
    super.key,
    this.showProfileBlur = true,
    this.showPlans = true,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          showProfileBlur && !showPlans
              ? 'WHO VIEWED MY PROFILE'
              : 'TELLONUMORA PREMIUM',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: ListView(
            children: [
              if (showProfileBlur) ...[
                const ProfileBlur(),
                const SizedBox(height: 16),
              ],
              if (showPlans) ...[
                const PremiumCarousel(),
                const SizedBox(height: 16),
              ],
              // BillingToggle(),
              // SizedBox(height: 16),
              // PremiumFeaturesList(),
            ],
          ),
        ),
      ),
    );
  }
}