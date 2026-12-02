import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/providers/protection_provider.dart';
import 'package:tellonumora_app/widgets/build_widgets/protection_widgets/protection_toggle.dart';

class ProtectionStatus extends ConsumerWidget {
  const ProtectionStatus({super.key});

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
          SizedBox(height: 15, width: 1),
          Text(
            "PROTECTION LEVEL",
            style: TextStyle(
              color: AppColors.darkTextColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            status,
            style: TextStyle(
              color: AppColors.darkTextColor,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10, width: 1),
          Text(
            "Enable protection against scam calls and messages.",
            style: TextStyle(color: AppColors.darkTextColor),
          ),
          SizedBox(height: 15, width: 1),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => {
                showModalBottomSheet(
                  context: context,
                  showDragHandle: true,
                  builder: (BuildContext context) => ProtectionToggle(protectionSettings: protectionSettings)
                )
              },
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.buttonSecondaryColor,
                foregroundColor: AppColors.mainColor,
                side: const BorderSide(color: AppColors.lineColor, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(32.0),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 0,
                ),
              ),
              child: Text(
                "START PROTECTION",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
