import 'package:flutter/material.dart';
import 'package:fast_contacts/fast_contacts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/screens/override_screens/contact_screen.dart';
import 'package:tellonumora_app/widgets/build_widgets/search_widgets/search_item.dart';
import 'package:tellonumora_app/services/contacts_service.dart';

class ContactSearch extends StatefulWidget {
  const ContactSearch({super.key});

  @override
  State<ContactSearch> createState() => _ContactSearchState();
}

class _ContactSearchState extends State<ContactSearch> {
  final SearchController controller = SearchController();
  late Future<List<Contact>> _contactsFuture;

  @override
  void initState() {
    super.initState();
    _contactsFuture = ContactsService.getContacts();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Contact>>(
      future: _contactsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return SearchAnchor.bar(
            isFullScreen: false,
            searchController: controller,
            barHintText: 'Search Contacts',
            barLeading: const Icon(Icons.search, color: AppColors.mainColor),
            barBackgroundColor: WidgetStateProperty.all(
              AppColors.buttonSecondaryColor,
            ),
            barShape: WidgetStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: const BorderSide(color: AppColors.lineColor, width: 1.5),
              ),
            ),
            viewBuilder: (_) =>
                const Center(child: CircularProgressIndicator()),
            suggestionsBuilder: (context, searchController) => [
              const Padding(
                padding: EdgeInsets.all(20.0),
                child: Center(child: Text("Loading device contacts...")),
              ),
            ],
            viewConstraints: const BoxConstraints(
              minHeight: 100.0,
              maxHeight: 350.0,
            ),
          );
        }

        final allContacts = snapshot.data ?? [];

        return SearchAnchor.bar(
          isFullScreen: false,
          searchController: controller,
          barLeading: const Icon(Icons.search, color: AppColors.mainColor),
          barHintText: 'Search Contacts',
          barHintStyle: WidgetStateProperty.all(
            TextStyle(color: AppColors.unselectedColor),
          ),
          barTextStyle: WidgetStateProperty.all(
            TextStyle(color: AppColors.mainColor),
          ),
          barBackgroundColor: WidgetStateProperty.all(
            AppColors.buttonSecondaryColor,
          ),
          barShape: WidgetStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: const BorderSide(color: AppColors.lineColor, width: 1.5),
            ),
          ),
          barTrailing: <Widget>[
            IconButton(
              icon: const Icon(
                Icons.contact_phone_outlined,
                color: AppColors.mainColor,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ContactScreen(),
                  ),
                );
              },
            ),
          ],
          viewLeading: const Padding(
            padding: EdgeInsets.only(left: 16.0, right: 8.0),
            child: Icon(Icons.search, color: AppColors.mainColor),
          ),
          dividerColor: AppColors.lineColor,
          viewBackgroundColor: AppColors.widgetColor,
          viewShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: AppColors.lineColor, width: 1.5),
          ),
          viewHeaderHintStyle: TextStyle(color: AppColors.mainColor),
          viewHeaderTextStyle: TextStyle(color: AppColors.mainColor),
          viewTrailing: <Widget>[
            IconButton(
              icon: const Icon(
                Icons.contact_phone_outlined,
                color: AppColors.mainColor,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ContactScreen(),
                  ),
                );
              },
            ),
          ],
          viewConstraints: const BoxConstraints(
            minHeight: 100.0,
            maxHeight: 350.0,
          ),
          viewBuilder: (Iterable<Widget> search) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: ListView(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                children: search.toList(),
              ),
            );
          },

          suggestionsBuilder: (context, searchController) {
            final query = searchController.text.toLowerCase();

            final filteredContacts = allContacts.where((contact) {
              final name = contact.displayName.toLowerCase();
              final phone = contact.phones.isNotEmpty
                  ? contact.phones.first.number
                  : '';
              return name.contains(query) || phone.contains(query);
            }).toList();

            final displayContacts = query.isEmpty
                ? filteredContacts.take(8).toList()
                : filteredContacts;

            if (displayContacts.isEmpty) {
              return [
                const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Center(child: Text('No contacts found')),
                ),
              ];
            }

            return displayContacts.map<Widget>((Contact contact) {
              final phoneNumber = contact.phones.isNotEmpty
                  ? contact.phones.first.number
                  : 'No phone number';

              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 0.0,
                ),
                child: SearchedItem(
                  number: phoneNumber,
                  name: contact.displayName,
                ),
              );
            }).toList();
          },
        );
      },
    );
  }
}
