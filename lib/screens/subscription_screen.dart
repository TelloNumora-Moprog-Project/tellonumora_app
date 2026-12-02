import 'package:flutter/material.dart';
import 'package:tellonumora_app/widgets/premium_widgets/profile_blur.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TELLONUMORA PREMIUM',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: ListView( 
            children: const [
              ProfileBlur(),
              SizedBox(height: 16),
            ]
            // Premium Carousel
            // Billing Toggle
            // Premium Features List
          ),
        ),
      ),
    );
  }
}
