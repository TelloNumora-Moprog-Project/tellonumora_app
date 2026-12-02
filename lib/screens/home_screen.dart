import 'package:flutter/material.dart';

import '../widgets/home_widgets/recent_calls.dart';
import '../widgets/home_widgets/protection.dart';
import '../widgets/essentials_widgets/search.dart';
import '../widgets/home_widgets/tags.dart';
import '../widgets/home_widgets/recommendations.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 16.0, right: 16.0),
      child: Column(
        children: [
          const ContactSearch(),
          const SizedBox(height: 20),
          const Expanded(child: MainHome()),
        ],
      ),
    );
  }
}

class MainHome extends StatelessWidget {
  const MainHome({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.0),
      child: ListView(
        children: [
          const Protection(),
          const SizedBox(height: 16),
          const RecentCalls(),
          const SizedBox(height: 16),
          const Tags(),
          const SizedBox(height: 16),
          const Recommendations(),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}
