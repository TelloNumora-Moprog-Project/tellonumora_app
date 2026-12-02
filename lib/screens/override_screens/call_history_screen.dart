import 'package:call_history/call_history.dart';
import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tellonumora_app/services/call_history_service.dart';
import 'package:tellonumora_app/services/contacts_service.dart';
import '../../widgets/build_widgets/call_history_widgets/call_item.dart';

class CallHistoryScreen extends StatelessWidget {
  const CallHistoryScreen({super.key});

  String _normalizePhone(String phone) {
    return phone.replaceAll(RegExp(r'[\s\-\(\)]'), '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Call History',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: FutureBuilder<List<dynamic>>(
            future: Future.wait([
              CallHistoryService.getCallLogs(),
              ContactsService.getContacts(),
            ]),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final entries = (snapshot.data?[0] as List<CallRecord>?) ?? [];
              final contacts = (snapshot.data?[1] as List<Contact>?) ?? [];

              if (entries.isEmpty) {
                return const Center(child: Text('No call history found'));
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

              return ListView.builder(
                itemCount: entries.length,
                itemBuilder: (context, index) {
                  final entry = entries[index];
                  final rawNumber = entry.number ?? 'Unknown';
                  final normalized = _normalizePhone(rawNumber);

                  final displayName = (entry.name != null &&
                          entry.name!.trim().isNotEmpty)
                      ? entry.name!
                      : (contactsMap[normalized] ?? rawNumber);

                  final type = entry.type.toString().split('.').last;
                  final formattedType = type.isNotEmpty
                      ? type[0].toUpperCase() + type.substring(1)
                      : 'Unknown';

                  final date = entry.timestamp != null
                      ? DateFormat('MMMM dd').format(
                          DateTime.fromMillisecondsSinceEpoch(entry.timestamp!),
                        )
                      : 'Unknown date';

                  return CallItem(
                    name: displayName,
                    number: rawNumber,
                    type: formattedType,
                    date: date,
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}