import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/screens/override_screens/contact_screen.dart';
import 'package:tellonumora_app/screens/override_screens/profile_screen.dart';
import 'package:tellonumora_app/widgets/build_widgets/search_widgets/search_item.dart';

class ContactSearch extends StatefulWidget {
  const ContactSearch({super.key});

  @override
  State<ContactSearch> createState() => _ContactSearchState();
}

class _ContactSearchState extends State<ContactSearch> {
  final SearchController controller = SearchController();

  static const searched = [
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
      barBackgroundColor: WidgetStateProperty.all(AppColors.widgetColor),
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
              MaterialPageRoute(builder: (context) => const ContactScreen()),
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
              MaterialPageRoute(builder: (context) => const ContactScreen()),
            );
          },
        ),
      ],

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
        return searched.map<Widget>((Map<String, String> contact) {
          return Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10.0,
              vertical: 0.0,
            ),
            child: SearchedItem(
              number: contact['number']!,
              name: contact['name']!,
            ),
          );
        }).toList();
      },
    );
  }
}
