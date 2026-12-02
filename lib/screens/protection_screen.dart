import 'package:flutter/material.dart';
import 'package:tellonumora_app/widgets/build_widgets/protection_widgets/latest_report.dart';
import 'package:tellonumora_app/widgets/build_widgets/protection_widgets/promotion.dart';
import 'package:tellonumora_app/widgets/build_widgets/protection_widgets/protection_status.dart';

class ProtectionScreen extends StatelessWidget {
  const ProtectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: ListView(
          children: [
            SizedBox(width: 1, height: 15),
            ProtectionStatus(),
            SizedBox(width: 1, height: 15),
            LatestReport(),
            SizedBox(width: 1, height: 15),
            Promotion()
          ],
        ),
      ),
    );
  }
}
