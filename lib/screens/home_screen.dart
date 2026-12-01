import 'package:flutter/material.dart';

import '../widgets/home_widgets/recent_calls.dart';
import '../widgets/home_widgets/search.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const HomeSearch(),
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
    return ListView(
      children: [
        const RecentCalls(),
        const SizedBox(height: 16),
      ],
    );
  }
}
