import 'package:flutter/material.dart';
import 'package:tellonumora_app/widgets/essentials_widgets/search.dart';


class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 16.0, right: 16.0),
      child: Column(
        children: [
          const ContactSearch(),
          const SizedBox(height: 20),
          const Expanded(child: MainMessage()),
        ],
      ),
    );
  }
}

class MainMessage extends StatelessWidget {
  const MainMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.0),
      child: ListView(
        children: [
          Text('This is chat screen'),
        ],
      ),
    );
  }
}
