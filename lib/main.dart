import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Screens
import 'package:tellonumora_app/screens/main_widgets/home_screen.dart';
import 'package:tellonumora_app/screens/main_widgets/menu_screen.dart';
import 'package:tellonumora_app/screens/main_widgets/protection_screen.dart';
import 'package:tellonumora_app/screens/main_widgets/chat_screen.dart';
import 'package:tellonumora_app/screens/override_widgets/settings_screen.dart';
import 'package:tellonumora_app/screens/main_widgets/navigation.dart';

// Packages
import 'package:tellonumora_app/app_accents.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // <-- Tambahkan di sini
      title: 'TelloNumora',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: mainColor),
        fontFamily: 'Lato',
      ),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  static const List<Widget> _screens = <Widget>[
    HomeScreen(),
    ChatScreen(),
    ProtectionScreen(),
    MenuScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png', height: 32),
            const SizedBox(width: 8),
            const Text(
              'TelloNumora',
              style: TextStyle(
                fontFamily: 'Amaranth',
                fontWeight: FontWeight.w700,
                fontSize: 26,
              ),
            ),
          ],
        ),
      ),
      body: _screens[_currentIndex],
      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}