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

    switch(protectionLevel){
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

    return Column(
      children: [
        Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10)
          ),
          child: Container(
            height: 250,
            width: 450,
            padding: EdgeInsets.fromLTRB(2, 6, 2, 6),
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
                          turns: -90/360, 
                          duration: Duration.zero,
                          child: CircularProgressIndicator(
                            value: .50 * (protectionLevel / 3),
                            color: barColor,
                            backgroundColor: Colors.grey,
                          ),
                        ),
                      )
                    )
                  )
                ),
                SizedBox(height: 15, width: 1),
                Text("PROTECTION LEVEL", style: TextStyle(
                  fontWeight: FontWeight.w400
                )),
                Text(status, style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 20
                )),
                SizedBox(height: 10, width: 1),
                Text(
                  "Enable protection against scam calls and messages.",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                SizedBox(height: 15, width: 1),
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.buttonColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    )
                  ),
                  onPressed: () => {
                    showModalBottomSheet(
                      context: context,
                      showDragHandle: true,
                      builder: (BuildContext context) => ProtectionToggle(protectionSettings: protectionSettings)
                    )
                  }, 
                  child: Text("Start Protection", style: TextStyle(
                    color: AppColors.buttonTextColor,
                    fontWeight: FontWeight.bold,
                  ))
                )
              ]
            )
          ),
        )
      ],
    );
  }
}