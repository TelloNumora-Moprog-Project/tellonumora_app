import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tellonumora_app/app_accents.dart';

const _darkModeKey = 'dark_mode';

Future<bool> loadSavedDarkMode() async {
  final prefs = await SharedPreferences.getInstance();
  final isDark = prefs.getBool(_darkModeKey) ?? false;
  AppColors.isDark = isDark;
  return isDark;
}

final initialDarkModeProvider = Provider<bool>((ref) => false);

class DarkModeNotifier extends Notifier<bool> {
  @override
  bool build() => ref.watch(initialDarkModeProvider);

  Future<void> setDarkMode(bool value) async {
    AppColors.isDark = value;
    state = value;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, value);
  }
}

final darkModeProvider = NotifierProvider<DarkModeNotifier, bool>(
  DarkModeNotifier.new,
);
