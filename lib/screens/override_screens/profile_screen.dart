import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const tagList = [
    'GOAT',
    'SIGMA',
    'Mr. Boring',
    'Hello',
    'Flutter',
    'Dart',
    'Doctor',
    'Engineer',
    'Developer',
    'Designer',
    'Artist',
    'Musician',
    'Athlete',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: Center(
            child: ListView(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.mainColor,
                  radius: 60,
                  child: Text(
                    'RG',
                    style: const TextStyle(color: Colors.white, fontSize: 40),
                  ),
                ),
                SizedBox(height: 16),
                Center(
                  child: Text(
                    'Rocky Gunawan',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColor,
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    '081234567890',
                    style: TextStyle(fontSize: 16, color: AppColors.mainColor),
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.buttonSecondaryColor,
                          foregroundColor: AppColors.mainColor,
                          side: const BorderSide(
                            color: AppColors.lineColor,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(32.0),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 0,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.call_outlined,
                              color: AppColors.mainColor,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Call",
                              style: TextStyle(
                                color: AppColors.mainColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 4),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.buttonSecondaryColor,
                          foregroundColor: AppColors.mainColor,
                          side: const BorderSide(
                            color: AppColors.lineColor,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(32.0),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 0,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.message_outlined,
                              color: AppColors.mainColor,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Message",
                              style: TextStyle(
                                color: AppColors.mainColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Container(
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
                        "TAGS",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: AppColors.lineColor,
                        ),
                      ),
                      WidgetDividers.titleDivider,
                      ClipRect(
                        child: SizedBox(
                          height: 100,
                          child: Wrap(
                            spacing: 4,
                            runSpacing: 0,
                            children: tagList.map((tag) {
                              return Chip(
                                label: Text('#$tag'),
                                side: const BorderSide(
                                  color: AppColors.lineColor,
                                  width: 1.5,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                backgroundColor: AppColors.buttonSecondaryColor,
                                labelStyle: const TextStyle(
                                  color: AppColors.mainColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: AppColors.buttonColor,
                            foregroundColor: AppColors.buttonTextColor,
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                          ),
                          child: Text("SHOW ALL TAGS"),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Container(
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
                        "YOUR RECENT CALLS WITH THE PERSON",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: AppColors.lineColor,
                        ),
                      ),
                      WidgetDividers.titleDivider,
                      _buildRecentCalls(
                        context,
                        "123-456-7890",
                        "Incoming",
                        "Today",
                      ),
                      _buildRecentCalls(
                        context,
                        "987-654-3210",
                        "Missed",
                        "Yesterday",
                      ),
                      _buildRecentCalls(
                        context,
                        "555-555-5555",
                        "Outgoing",
                        "2 days ago",
                      ),
                      WidgetDividers.bottomDivider,
                      SizedBox(
                        width: double.infinity,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: AppColors.buttonColor,
                            foregroundColor: AppColors.buttonTextColor,
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                          ),
                          child: Text("SHOW ALL CALLS"),
                          onPressed: () {},
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: AppColors.widgetColor,
                    borderRadius: BorderRadius.circular(20.0),
                    border: Border.all(color: AppColors.lineColor, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Text(
                            "ACTIONS",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: AppColors.lineColor,
                            ),
                          ),
                          WidgetDividers.titleDivider,
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.buttonSecondaryColor,
                              foregroundColor: AppColors.mainColor,
                              side: const BorderSide(
                                color: AppColors.lineColor,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(32.0),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 0,
                              ),
                            ),
                            child: Row(
                              children: [
                                const SizedBox(width: 8),
                                Icon(
                                  Icons.add,
                                  color: AppColors.mainColor,
                                  size: 24,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "Add a Tag",
                                  style: TextStyle(
                                    color: AppColors.mainColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.buttonSecondaryColor,
                              foregroundColor: AppColors.mainColor,
                              side: const BorderSide(
                                color: AppColors.lineColor,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(32.0),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 0,
                              ),
                            ),
                            child: Row(
                              children: [
                                const SizedBox(width: 8),
                                Icon(
                                  Icons.create_outlined,
                                  color: AppColors.mainColor,
                                  size: 24,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "Edit this Contact",
                                  style: TextStyle(
                                    color: AppColors.mainColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.dangerBackgroundColor,
                              foregroundColor: AppColors.dangerColor,
                              side: const BorderSide(
                                color: AppColors.dangerLineColor,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(32.0),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 0,
                              ),
                            ),
                            child: Row(
                              children: [
                                const SizedBox(width: 8),
                                Icon(
                                  Icons.block_outlined,
                                  color: AppColors.dangerColor,
                                  size: 24,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "Block this Contact",
                                  style: TextStyle(
                                    color: AppColors.dangerColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      WidgetDividers.divider,
                    ],
                  ),
                ),
                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRecentCalls(
    BuildContext context,
    String number,
    String type,
    String date,
  ) {
    IconData callIcon;
    Color iconColor;

    switch (type) {
      case "Incoming":
        callIcon = Icons.call_received;
        iconColor = AppColors.mainColor;
        break;

      case "Missed":
        callIcon = Icons.call_missed;
        iconColor = AppColors.mainColor;
        break;

      case "Outgoing":
        callIcon = Icons.call_made;
        iconColor = AppColors.mainColor;
        break;

      case "Spam Call":
        callIcon = Icons.warning_amber;
        iconColor = AppColors.dangerColor;
        break;

      default:
        callIcon = Icons.call;
        iconColor = AppColors.mainColor;
    }

    return Column(
      children: [
        OutlinedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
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
            leading: Icon(
              Icons.account_circle_outlined,
              color: AppColors.mainColor,
              size: 32,
            ),
            title: Text(
              number,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
              ),
            ),
            subtitle: Row(
              children: [
                Icon(callIcon, size: 16, color: iconColor),
                SizedBox(width: 4),
                Text(type, style: TextStyle(color: iconColor)),
              ],
            ),
            trailing: Text(
              date,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
              ),
            ),
          ),
        ),
        WidgetDividers.divider,
      ],
    );
  }
}
