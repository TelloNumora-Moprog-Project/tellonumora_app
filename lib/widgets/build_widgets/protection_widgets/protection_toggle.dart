import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/providers/protection_provider.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/screens/override_screens/blacklist_screen.dart';

class ProtectionToggle extends StatelessWidget {
  const ProtectionToggle({super.key, required this.protectionSettings});

  final ProtectionSettings protectionSettings;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 500,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ToggleButton(
            id: "call_protection", 
            name: "Call Protection",
            desc: "Turning this on will prevent you from receiving calls with spam indication",
          ),
          SizedBox(width: 1, height: 15),
          ToggleButton(
            id: "msg_protection", 
            name: "Message Protection", 
            desc: "Turning this on will prevent you from receiving messages with spam indication"
          ),
          SizedBox(width: 1, height: 15),
          TextButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BlacklistScreen()
                  ),
                );
            }, 
            style: TextButton.styleFrom(
              backgroundColor: AppColors.buttonColor,
              padding: EdgeInsets.fromLTRB(70, 0, 70, 0)
            ),
            child: Text("Manage Blacklists", style: TextStyle(
              color: AppColors.buttonSecondaryColor,
              fontWeight: FontWeight.bold
            )),
          )
        ],
      ),
    );
  }
}

class ToggleButton extends ConsumerWidget {
  const ToggleButton({super.key, required this.id, required this.name, required this.desc});

  final String id;
  final String name;
  final String desc;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bool current = ref.watch(protectionProvider).getCurrent(id);

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10)
      ),
      child: Container(
        color: AppColors.widgetColor,
        width: 350,
        height: 150,
        padding: EdgeInsets.fromLTRB(10, 0, 10, 0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(name, style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold
            )),
            Switch(
              onChanged: (v) => ref.read(protectionProvider.notifier).toggleById(id), 
              value: current
            ),
            SizedBox(child: Text(desc, textAlign: TextAlign.center))
          ],
        ),
        
      ),
    );
  }
}