import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/providers/protection_provider.dart';

class Protection extends ConsumerWidget {
  const Protection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final protectionSettings = ref.watch(protectionProvider);
    final protectionLevel = protectionSettings.getProtectionLevel();

    Color barColor;
    String status;

    switch (protectionLevel) {
      case 2:
        barColor = Colors.yellow;
        status = "Medium";
      case 3:
        barColor = Colors.green;
        status = "High";
      default:
        barColor = Colors.red;
        status = "Low";
    }

    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: AppColors.darkElementBackgroundColor,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(
          color: AppColors.darkElementBackgroundColor,
          width: 1.5,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "YOUR PROTECTION LEVEL",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.darkTextColor,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 15),
          ClipRect(
            child: Align(
              heightFactor: 0.5,
              alignment: AlignmentGeometry.topCenter,
              child: SizedBox(
                width: 120,
                height: 120,
                child: Padding(
                  padding: const EdgeInsets.all(6.0),
                  child: AnimatedRotation(
                    turns: -90 / 360,
                    duration: Duration.zero,
                    child: CircularProgressIndicator(
                      value: .50 * (protectionLevel / 3),
                      color: barColor,
                      backgroundColor: const Color.fromARGB(255, 224, 224, 224),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Text(
            status,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: barColor,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Enable protection against scam calls and messages.",
            style: TextStyle(color: AppColors.darkTextColor),
          ),
        ],
      ),
    );
  }
}