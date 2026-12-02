import 'package:flutter/material.dart';

import 'package:tellonumora_app/app_accents.dart';

class LatestReport extends StatelessWidget {
  const LatestReport({super.key});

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
            "LAST 30 DAYS REPORT",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppColors.lineColor,
            ),
          ),
          WidgetDividers.divider,
          Info(amount: "5,961,282", desc: "NUMBER REPORTED FOR FRAUD"),
          WidgetDividers.divider,
          Info(
            amount: "77,148,489",
            desc: "POTENTIAL SMS FRAUD DETECTED AND FILTERED",
          ),
          WidgetDividers.divider,
          Info(
            amount: "111,665,319",
            desc: "POTENTIAL PHONE CALL FRAUD PREVENTED",
          ),
        ],
      ),
    );
  }
}

class Info extends StatelessWidget {
  final String amount;
  final String desc;

  const Info({super.key, required this.amount, required this.desc});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.buttonSecondaryColor,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: AppColors.lineColor, width: 1.5),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            amount,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.mainColor, fontWeight: FontWeight.bold, fontSize: 25),
          ),
          SizedBox(width: 1, height: 5),
          Text(
            desc,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.mainColor, fontSize: 15),
          ),
        ],
      ),
    );
  }
}
