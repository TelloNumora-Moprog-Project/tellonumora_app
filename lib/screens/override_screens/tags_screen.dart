import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/dummy/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:tellonumora_app/widgets/profile_widgets/phone_tags_wrap.dart';

class TagsScreen extends StatelessWidget {
  final String phone;
  final String title;

  const TagsScreen({super.key, required this.phone, this.title = 'YOUR TAGS'});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(child: PhoneTagsWrap(phone: phone)),
      ),
    );
  }
}
