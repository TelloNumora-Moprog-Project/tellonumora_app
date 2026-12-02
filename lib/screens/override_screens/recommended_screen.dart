import 'package:flutter/material.dart';
import 'package:tellonumora_app/widgets/build_widgets/recommended_widgets/recommended_item.dart';

class RecommendedScreen extends StatelessWidget {
  const RecommendedScreen({super.key});

  // Data dummy sementara, nanti diganti riwayat panggilan asli dari HP
  static const recommend = [
    {'number': '0812-3456-7890', 'name': 'John Doe'},
    {'number': '0857-1122-3344', 'name': 'Jane Smith'},
    {'number': '0813-9988-7766', 'name': 'Alice Johnson'},
    {'number': '0812-3456-7890', 'name': 'John Doe'},
    {'number': '0857-1122-3344', 'name': 'Jane Smith'},
    {'number': '0813-9988-7766', 'name': 'Alice Johnson'},
    {'number': '0812-3456-7890', 'name': 'John Doe'},
    {'number': '0857-1122-3344', 'name': 'Jane Smith'},
    {'number': '0813-9988-7766', 'name': 'Alice Johnson'},
    {'number': '0812-3456-7890', 'name': 'John Doe'},
    {'number': '0857-1122-3344', 'name': 'Jane Smith'},
    {'number': '0813-9988-7766', 'name': 'Alice Johnson'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'RECOMMENDED CONTACTS',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: ListView(
            // Ubah setiap data panggilan menjadi widget CallItem
            children: recommend.map<Widget>((Map<String, String> contact) {
              return RecommendedItem(
                number: contact['number']!,
                name: contact['name']!,
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
