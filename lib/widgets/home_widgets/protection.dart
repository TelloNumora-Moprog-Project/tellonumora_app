import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';

class Protection extends StatelessWidget {
  const Protection({super.key});
  

  @override
  Widget build(BuildContext context) {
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
          SizedBox(height: 15),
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
                      value: .15,
                      color: Colors.red,
                      backgroundColor: const Color.fromARGB(255, 224, 224, 224),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Text(
            "Low",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Colors.red,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Enable protection agains scam calls and messages.",
            style: TextStyle(color: AppColors.darkTextColor),
          ),
          SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                
              },
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.buttonSecondaryColor,
                foregroundColor: AppColors.mainColor,
                side: const BorderSide(color: AppColors.lineColor, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
                
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              ),
              child: Text(
                "Enable Protection",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.mainColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
