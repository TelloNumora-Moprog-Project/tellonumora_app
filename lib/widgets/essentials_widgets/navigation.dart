
import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';

class AppBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;

  const AppBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: AppColors.lineColor, width: 1.5)
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: NavigationBarTheme(
            data: NavigationBarThemeData(
              backgroundColor: AppColors.elementBackgroundColor,
              indicatorColor: Colors.transparent,
              overlayColor: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.pressed)) {
                  return AppColors.selectedColor.withValues(alpha: 0.5);
                }
                return null;
              }),
          
              iconTheme: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return IconThemeData(color: AppColors.selectedColor, size: 26);
                }
                return IconThemeData(color: AppColors.unselectedColor, size: 26);
              }),
          
              labelTextStyle: WidgetStateProperty.resolveWith((states) {
                if (states.contains(WidgetState.selected)) {
                  return TextStyle(color: AppColors.selectedColor, fontWeight: FontWeight.bold);
                }
                return TextStyle(color: AppColors.unselectedColor);
              }),
            ),
            child: NavigationBar(
              onDestinationSelected: onDestinationSelected,
              selectedIndex: currentIndex,
              indicatorColor: Colors.transparent,
              destinations: const <Widget>[
                NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Messages'),
                NavigationDestination(icon: Icon(Icons.shield_outlined), label: 'Protection'),
                NavigationDestination(icon: Icon(Icons.menu), label: 'Menu'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
