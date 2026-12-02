import 'package:fast_contacts/fast_contacts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/providers/dialpad_provider.dart';
import 'package:tellonumora_app/widgets/build_widgets/dialpad_widgets/dialpad_key.dart';
import 'package:tellonumora_app/screens/override_screens/call_screen.dart';

class DialpadScreen extends ConsumerWidget {
  const DialpadScreen({super.key});

  static const keys = [
    {'digit': '1', 'letters': ''},
    {'digit': '2', 'letters': 'ABC'},
    {'digit': '3', 'letters': 'DEF'},
    {'digit': '4', 'letters': 'GHI'},
    {'digit': '5', 'letters': 'JKL'},
    {'digit': '6', 'letters': 'MNO'},
    {'digit': '7', 'letters': 'PQRS'},
    {'digit': '8', 'letters': 'TUV'},
    {'digit': '9', 'letters': 'WXYZ'},
    {'digit': '*', 'letters': ''},
    {'digit': '0', 'letters': '+'},
    {'digit': '#', 'letters': ''},
  ];

  String _normalizePhone(String phone) {
    String result = phone.replaceAll(RegExp(r'[^0-9+]'), '');
    if (result.startsWith('+62')) {
      result = '0${result.substring(3)}';
    }
    return result;
  }

  String? _findContactName(List<Contact> contacts, String number) {
    final target = _normalizePhone(number);
    if (target.isEmpty) return null;
    for (final contact in contacts) {
      for (final phone in contact.phones) {
        if (_normalizePhone(phone.number) == target) {
          return contact.displayName;
        }
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final number = ref.watch(dialedNumberProvider);
    final numberController = ref.read(dialedNumberProvider.notifier);
    final contacts = ref.watch(dialpadContactsProvider).value ?? [];
    final contactName = _findContactName(contacts, number);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'DIALPAD',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            bottom: 40,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: AppColors.widgetColor,
                  borderRadius: BorderRadius.circular(20.0),
                  border: Border.all(color: AppColors.lineColor, width: 1.5),
                ),
                child: Column(
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        number.isEmpty ? 'Enter number' : number,
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: number.isEmpty
                              ? AppColors.unselectedColor
                              : AppColors.mainColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      contactName ??
                          (number.isEmpty
                              ? 'Type a number below'
                              : 'Unknown number'),
                      style: TextStyle(
                        fontWeight: contactName != null
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: AppColors.unselectedColor,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 360),
                child: GridView.count(
                  crossAxisCount: 3,
                  shrinkWrap: true,
                  childAspectRatio: 1.4,
                  physics: const NeverScrollableScrollPhysics(),
                  children: keys.map<Widget>((Map<String, String> key) {
                    return DialpadKey(
                      digit: key['digit']!,
                      letters: key['letters']!,
                      onPressed: () => numberController.update(
                        (state) => state + key['digit']!,
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const SizedBox(width: 48),
                  SizedBox(
                    width: 72,
                    height: 72,
                    child: OutlinedButton(
                      onPressed: number.isEmpty
                          ? null
                          : () {
                              final resolvedName = contactName ?? '';
                              final dialNumber = number;
                              
                              numberController.state = '';

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => CallScreen(
                                    name: resolvedName,
                                    number: dialNumber,
                                  ),
                                ),
                              );
                            },
                      style: OutlinedButton.styleFrom(
                        shape: const CircleBorder(),
                        backgroundColor: AppColors.buttonColor,
                        foregroundColor: AppColors.buttonTextColor,
                        disabledBackgroundColor: AppColors.widgetColor,
                        disabledForegroundColor: AppColors.unselectedColor,
                        side: const BorderSide(
                          color: AppColors.lineColor,
                          width: 1.5,
                        ),
                        padding: EdgeInsets.zero,
                      ),
                      child: const Icon(Icons.call, size: 32),
                    ),
                  ),
                  SizedBox(
                    width: 48,
                    child: GestureDetector(
                      onLongPress: () => numberController.state = '',
                      child: IconButton(
                        onPressed: number.isEmpty
                            ? null
                            : () => numberController.update(
                                (state) => state.substring(0, state.length - 1),
                              ),
                        icon: const Icon(Icons.backspace_outlined),
                        color: AppColors.mainColor,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}