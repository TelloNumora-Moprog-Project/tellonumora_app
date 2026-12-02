import 'package:call_history/call_history.dart';
import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tellonumora_app/screens/override_screens/profile_screen.dart';
import 'package:tellonumora_app/services/call_history_service.dart';
import 'package:tellonumora_app/services/contacts_service.dart';

import '../../app_accents.dart';
import '../../screens/override_screens/call_history_screen.dart';

class RecentCalls extends StatelessWidget {
  const RecentCalls({super.key});

  String _normalizePhone(String phone) {
    return phone.replaceAll(RegExp(r'[\s\-\(\)]'), '');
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
            "RECENT CALLS",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppColors.lineColor,
            ),
          ),
          WidgetDividers.titleDivider,
          FutureBuilder<List<dynamic>>(
            future: Future.wait([
              CallHistoryService.getCallLogs(),
              ContactsService.getContacts(),
            ]),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                );
              }

              final callRecords =
                  (snapshot.data?[0] as List<CallRecord>?) ?? [];
              final contacts =
                  (snapshot.data?[1] as List<Contact>?) ?? [];

              final recentCalls = callRecords.take(3).toList();

              if (recentCalls.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('No recent calls'),
                );
              }

              final contactsMap = <String, String>{};
              for (final contact in contacts) {
                for (final phone in contact.phones) {
                  final normalized = _normalizePhone(phone.number);
                  if (normalized.isNotEmpty) {
                    contactsMap[normalized] = contact.displayName;
                  }
                }
              }

              return Column(
                children: recentCalls.map((entry) {
                  final rawNumber = entry.number ?? 'Unknown';
                  final normalized = _normalizePhone(rawNumber);

                  final displayName = (entry.name != null &&
                          entry.name!.trim().isNotEmpty)
                      ? entry.name!
                      : (contactsMap[normalized] ?? rawNumber);

                  final date = entry.timestamp != null
                      ? DateFormat('MMM dd').format(
                          DateTime.fromMillisecondsSinceEpoch(entry.timestamp!),
                        )
                      : 'Unknown date';

                  final type = entry.type.toString().split('.').last;
                  final formattedType = type.isNotEmpty
                      ? type[0].toUpperCase() + type.substring(1)
                      : 'Unknown';

                  return _buildRecentCalls(
                    context,
                    displayName,
                    rawNumber,
                    formattedType,
                    date,
                  );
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
              child: const Text("SHOW ALL CALLS"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CallHistoryScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentCalls(
    BuildContext context,
    String name,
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
      case "Outgoing":
        callIcon = Icons.call_made;
        iconColor = AppColors.mainColor;
        break;
      case "Missed":
        callIcon = Icons.call_missed;
        iconColor = AppColors.dangerColor;
        break;
      case "Rejected":
        callIcon = Icons.call_end;
        iconColor = AppColors.dangerColor;
        break;
      case "Blocked":
        callIcon = Icons.block;
        iconColor = AppColors.dangerColor;
        break;
      case "Voicemail":
        callIcon = Icons.voicemail;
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
              MaterialPageRoute(
                builder: (context) => ProfileScreen(
                  name: name,
                  number: number,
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
            leading: Icon(
              Icons.account_circle_outlined,
              color: AppColors.mainColor,
              size: 32,
            ),
            title: Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
              ),
            ),
            subtitle: Row(
              children: [
                Icon(callIcon, size: 16, color: iconColor),
                const SizedBox(width: 4),
                Text(type, style: TextStyle(color: iconColor)),
              ],
            ),
            trailing: Text(
              date,
              style: const TextStyle(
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