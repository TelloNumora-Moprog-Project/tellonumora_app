import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tellonumora_app/screens/home_screen.dart';
import 'package:tellonumora_app/screens/menu_screen.dart';
import 'package:tellonumora_app/screens/protection_screen.dart';
import 'package:tellonumora_app/screens/message_screen.dart';
import 'package:tellonumora_app/widgets/essentials_widgets/navigation.dart';
import 'package:tellonumora_app/screens/override_screens/dialpad_screen.dart';
import 'package:tellonumora_app/screens/start_screen.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/providers/message_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final savedPhone = prefs.getString('saved_phone') ?? '';
  final savedName = prefs.getString('saved_name') ?? '';
  final isLoggedIn = savedPhone.isNotEmpty;

  runApp(
    ProviderScope(
      overrides: [
        initialPhoneProvider.overrideWithValue(savedPhone),
        initialNameProvider.overrideWithValue(savedName),
      ],
      child: MyApp(isLoggedIn: isLoggedIn),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;

  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TelloNumora',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.mainColor),
        fontFamily: 'Lato',
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.backgroundColor,
          scrolledUnderElevation: 0,
        ),
        scaffoldBackgroundColor: AppColors.backgroundColor,
      ),
      home: isLoggedIn ? const MainScreen() : const StartScreen(),
    );
  }
}

class MainScreen extends ConsumerStatefulWidget {
  const MainScreen({super.key});

  @override
  ConsumerState<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends ConsumerState<MainScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    if (ref.read(currentUserProvider).isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const StartScreen()),
          (Route<dynamic> route) => false,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (ref.watch(currentUserProvider).isEmpty) {
      return const Scaffold(body: SizedBox.shrink());
    }
    return Scaffold(
      floatingActionButton: _currentIndex == 0
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DialpadScreen(),
                  ),
                );
              },
              backgroundColor: AppColors.mainColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: AppColors.lineColor, width: 1.5),
              ),
              child: const Icon(Icons.dialpad, color: Colors.white),
            )
          : null,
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
      body: _currentIndex == 0
          ? HomeScreen()
          : _currentIndex == 1
          ? MessageScreen()
          : _currentIndex == 2
          ? ProtectionScreen()
          : MenuScreen(),
      bottomNavigationBar: AppBottomNavigationBar(
        currentIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
      ),
    );
  }
}
