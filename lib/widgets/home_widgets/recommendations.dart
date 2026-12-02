import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/screens/override_screens/contact_screen.dart';
import 'package:tellonumora_app/screens/override_screens/profile_screen.dart';
import 'package:fast_contacts/fast_contacts.dart';
import 'package:tellonumora_app/services/contacts_service.dart';

class Recommendations extends StatefulWidget {
  const Recommendations({super.key});

  @override
  State<Recommendations> createState() => _RecommendationsState();
}

class _RecommendationsState extends State<Recommendations> {
  late Future<List<Contact>> _randomContactsFuture;

  @override
  void initState() {
    super.initState();
    _randomContactsFuture = _getThreeRandomContacts();
  }

  Future<List<Contact>> _getThreeRandomContacts() async {
    final allContacts = await ContactsService.getContacts();

    final validContacts = allContacts.where((contact) {
      return contact.displayName.trim().isNotEmpty &&
          contact.phones.isNotEmpty;
    }).toList();

    validContacts.shuffle();
    return validContacts.take(3).toList();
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
            "RECOMMENDED CONTACTS",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppColors.lineColor,
            ),
          ),
          WidgetDividers.titleDivider,
          FutureBuilder<List<Contact>>(
            future: _randomContactsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24.0),
                  child: CircularProgressIndicator(),
                );
              }

              final contacts = snapshot.data ?? [];

              if (contacts.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16.0),
                  child: Text(
                    "No contacts available",
                    style: TextStyle(color: AppColors.mainColor),
                  ),
                );
              }

              return Column(
                children: contacts.map((contact) {
                  final name = contact.displayName;
                  final number = contact.phones.first.number;
                  return _buildRecommendedContact(context, name, number);
                }).toList(),
              );
            },
          ),
          WidgetDividers.bottomDivider,
          SizedBox(
            width: double.infinity,
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: AppColors.buttonColor,
                foregroundColor: AppColors.buttonTextColor,
                textStyle: const TextStyle(fontWeight: FontWeight.bold),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
              ),
              child: const Text("SHOW ALL CONTACTS"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ContactScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendedContact(
    BuildContext context,
    String contactName,
    String contactNumber,
  ) {
    final initial = contactName.isNotEmpty ? contactName[0].toUpperCase() : '?';

    return Column(
      children: [
        OutlinedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProfileScreen(
                  name: contactName,
                  number: contactNumber,
                ),
              ),
            );
          },
          style: OutlinedButton.styleFrom(
            backgroundColor: AppColors.buttonSecondaryColor,
            foregroundColor: AppColors.mainColor,
            side: const BorderSide(color: AppColors.lineColor, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32.0),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
          ),
          child: ListTile(
            visualDensity: const VisualDensity(vertical: -3),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 0,
            ),
            minVerticalPadding: 0,
            leading: CircleAvatar(
              backgroundColor: AppColors.mainColor,
              child: Text(initial, style: const TextStyle(color: Colors.white)),
            ),
            title: Text(
              contactName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
              ),
            ),
            subtitle: Text(
              contactNumber,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppColors.mainColor),
            ),
          ),
        ),
        WidgetDividers.divider,
      ],
    );
  }
}