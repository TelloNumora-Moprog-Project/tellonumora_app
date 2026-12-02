import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';

class DialpadKey extends StatelessWidget {
  final String digit;
  final String letters;
  final VoidCallback onPressed;

  const DialpadKey({
    super.key,
    required this.digit,
    required this.letters,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          shape: const CircleBorder(),
          backgroundColor: AppColors.buttonSecondaryColor,
          foregroundColor: AppColors.mainColor,
          side: const BorderSide(color: AppColors.lineColor, width: 1.5),
          padding: EdgeInsets.zero,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              digit,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
              ),
            ),
            if (letters.isNotEmpty)
              Text(
                letters,
                style: const TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.5,
                  color: AppColors.mainColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
