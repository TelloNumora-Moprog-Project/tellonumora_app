import 'package:flutter/material.dart';
import 'package:tellonumora_app/widgets/build_widgets/contacts_widgets/contact_item.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:fast_contacts/fast_contacts.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'YOUR CONTACTS',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: FutureBuilder<List<Contact>>(
            future: fetchContacts(),
            builder: (context, AsyncSnapshot snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              } else if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('No contacts found.'));
              } else {
                final contacts = snapshot.data!;
                return ListView.builder(
                  itemCount: contacts.length,
                  itemBuilder: (context, index) {
                    final contact = contacts[index];

                    final phoneNumber = contact.phones.isNotEmpty
                        ? contact.phones.first.number
                        : 'No number';
                    return ContactItem(
                      number: phoneNumber,
                      name: contact.displayName,
                    );
                  },
                );
              }
            },
          ),
        ),
      ),
    );
  }

  Future<List<Contact>> fetchContacts() async {
    bool isGranted = await Permission.contacts.status.isGranted;
    if (!isGranted) {
      isGranted = await Permission.contacts.request().isGranted;
    }
    if (!isGranted) {
      throw Exception('Contacts permission denied');
    }
    return await FastContacts.getAllContacts();
  }
}
