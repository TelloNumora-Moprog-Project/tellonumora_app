import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:share_plus/share_plus.dart';

class Promotion extends StatelessWidget {
  const Promotion({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.elementBackgroundColor,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(
          color: AppColors.darkElementBackgroundColor,
          width: 1.5,
        ),
      ),
      child: Container(
        padding: EdgeInsets.fromLTRB(0, 30, 0, 30),
        child: Column(
          children: [
            Image.asset('assets/images/promotion_logo.png', height: 200),
            Padding(
              padding: EdgeInsetsGeometry.fromLTRB(20, 0, 20, 0),
              child: Column(
                children: [
                  Text("If I Can't Protect Them, Who Will ?", 
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "Phone and SMS scams mostly target middle-aged and elderly individuals."
                    " Make sure your loved ones are safe by recommending TelloNumora's lifetime free spam protection.",
                    textAlign: TextAlign.center
                  ),
                ],
              ),
            ),
            SizedBox(width: 1, height: 10),
            TextButton(
              onPressed: () async {
                await SharePlus.instance.share(
                  ShareParams(
                    text: "Phone and SMS scams target middle-aged and elderly people the most.\n"
                      "You can stay safe with TelloNumora's free lifetime spam protection.\n"
                      "I use it myself and I recommend it to you. Click to download: https://www.google.com"
                  )
                );
              }, 
              style: TextButton.styleFrom(
                backgroundColor: AppColors.buttonColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: EdgeInsets.fromLTRB(70, 0, 70, 0)
              ),
              child: Text("Recommend Now", style: TextStyle(
                color: Colors.white
              ))
            )
          ],
        ),
      ),
    );
  }
}