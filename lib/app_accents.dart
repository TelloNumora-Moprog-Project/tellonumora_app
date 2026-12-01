import 'package:flutter/material.dart';

class AppColors {
  static const Color mainColor = Color(0xFF1B5E20);
  static const Color selectedColor = Color(0xFF2E7D32);
  static const Color unselectedColor = Color(0xFF466646);
  static const Color widgetColor = Color(0xFFC8E6C9);
  static const Color buttonSecondaryColor = Color(0xFFDCEDC8);
  static const Color lineColor = Color(0xFF1B5E20);
  static const Color buttonColor = Color(0xFF1B5E20);
  static const Color buttonTextColor = Colors.white;
  static const Color elementBackgroundColor = Color(0xFFC8E6C9);
  static const Color hintTextColor = Color.fromARGB(255, 124, 160, 125);

  static const Color darkElementBackgroundColor = Color.fromARGB(
    255,
    15,
    56,
    16,
  );
  static const Color darkTextColor = Colors.white;
}

class WidgetDividers {
  static final Divider titleDivider = Divider(
    height: 24,
    thickness: 1,
    color: AppColors.lineColor,
  );
  static final Divider divider = Divider(
    height: 2,
    thickness: 0,
    color: Colors.transparent,
  );
  static final Divider bottomDivider = Divider(
    height: 8,
    thickness: 0,
    color: Colors.transparent,
  );
}
