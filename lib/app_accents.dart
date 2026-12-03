import 'package:flutter/material.dart';
class AppColors {
  static bool isDark = false;

  static Color _pick(Color light, Color dark) => isDark ? dark : light;

  static const Color seedColor = Color(0xFF1B5E20);
  static const Color buttonTextColor = Colors.white;
  static const Color darkTextColor = Colors.white;

  static Color get mainColor =>
      _pick(const Color(0xFF1B5E20), const Color(0xFF43A047));
  static Color get selectedColor =>
      _pick(const Color(0xFF2E7D32), const Color(0xFF66BB6A));
  static Color get unselectedColor =>
      _pick(const Color(0xFF466646), const Color(0xFF8FB591));

  // Surfaces.
  static Color get backgroundColor =>
      _pick(Colors.white, const Color(0xFF0D140E));
  static Color get widgetColor =>
      _pick(const Color(0xFFC8E6C9), const Color(0xFF1B2B1D));
  static Color get elementBackgroundColor =>
      _pick(const Color(0xFFC8E6C9), const Color(0xFF1B2B1D));
  static Color get buttonSecondaryColor =>
      _pick(const Color(0xFFDCEDC8), const Color(0xFF243828));
  static Color get hintTextColor =>
      _pick(const Color(0xFFC8E6C9), const Color(0xFF2F4A33));

  static Color get lineColor =>
      _pick(const Color(0xFF1B5E20), const Color(0xFF4CAF50));

  static Color get buttonColor =>
      _pick(const Color(0xFF1B5E20), const Color(0xFF2E7D32));
  static Color get disabledButtonColor => _pick(
    const Color.fromARGB(255, 110, 136, 110),
    const Color(0xFF3A4D3C),
  );

  static Color get dangerColor =>
      _pick(const Color(0xFFD32F2F), const Color(0xFFEF5350));
  static Color get dangerLineColor => _pick(
    const Color.fromARGB(255, 92, 20, 20),
    const Color(0xFFFF8A80),
  );
  static Color get dangerBackgroundColor => _pick(
    const Color.fromRGBO(255, 238, 238, 1),
    const Color(0xFF3A1F1F),
  );

  static Color get darkElementBackgroundColor => _pick(
    const Color.fromARGB(255, 15, 56, 16),
    const Color(0xFF1A4D1D),
  );
}

class WidgetDividers {
  static Divider get titleDivider =>
      Divider(height: 24, thickness: 1, color: AppColors.lineColor);
  static Divider get divider =>
      const Divider(height: 6, thickness: 0, color: Colors.transparent);
  static Divider get bottomDivider =>
      const Divider(height: 8, thickness: 0, color: Colors.transparent);
}
