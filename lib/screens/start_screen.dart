import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lottie/lottie.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/main.dart';
import 'package:tellonumora_app/providers/message_provider.dart';
import 'package:tellonumora_app/providers/user_provider.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("")),
      body: Center(
        child: Align(
          alignment: const Alignment(0, -0.2),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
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
                  SizedBox(height: 30),
                  Lottie.asset('assets/lotties/start.json'),
                  Text(
                    'Get started with protecting your information.',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (BuildContext context) =>
                              const _SignInSheet(),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.buttonSecondaryColor,
                        foregroundColor: AppColors.mainColor,
                        side: BorderSide(
                          color: AppColors.lineColor,
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(32.0),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 0,
                        ),
                      ),
                      child: Text(
                        "Get started",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SignInSheet extends ConsumerStatefulWidget {
  const _SignInSheet();

  @override
  ConsumerState<_SignInSheet> createState() => _SignInSheetState();
}

class _SignInSheetState extends ConsumerState<_SignInSheet> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();

  bool _needsName = false;
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _phoneController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: AppColors.unselectedColor),
      filled: true,
      fillColor: AppColors.buttonSecondaryColor,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: AppColors.lineColor, width: 1.5),
      ),
    );
  }

  Future<void> _submit() async {
    if (_loading) return;

    final rawPhone = _phoneController.text.trim();
    final phoneError = validatePhoneInput(rawPhone);
    if (phoneError != null) {
      setState(() => _error = phoneError);
      return;
    }
    final phone = normalizePhone(rawPhone);

    try {
      if (_needsName) {
        final name = _nameController.text.trim();
        if (name.isEmpty) {
          setState(() => _error = "Please enter your name to continue.");
          return;
        }
        setState(() => _loading = true);
        await registerUser(ref, phone, name);
        await _signIn(phone, name);
        return;
      }

      setState(() => _loading = true);
      final savedName = await findRegisteredName(ref, phone);
      if (!mounted) return;

      if (savedName != null) {
        await _signIn(phone, savedName);
      } else {
        setState(() {
          _loading = false;
          _needsName = true;
          _error = null;
        });
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = "Something went wrong. Please try again.";
      });
    }
  }

  Future<void> _signIn(String phone, String name) async {
    await ref.read(currentUserNameProvider.notifier).setName(name);
    await ref.read(currentUserProvider.notifier).setPhone(phone);

    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const MainScreen()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          left: 16,
          right: 16,
          top: 16,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 24),
            Text(
              _needsName ? "Create your profile" : "Enter your phone number",
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              enabled: !_loading,
              textInputAction: _needsName
                  ? TextInputAction.next
                  : TextInputAction.done,
              onSubmitted: _needsName ? null : (_) => _submit(),
              onChanged: (_) {
                if (_error != null || _needsName) {
                  setState(() {
                    _error = null;
                    _needsName = false;
                  });
                }
              },
              decoration: _decoration("Phone number"),
            ),
            if (_needsName) ...[
              const SizedBox(height: 10),
              Text(
                "This number hasn't been used before. "
                "Please enter your name to create your profile.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.unselectedColor,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _nameController,
                autofocus: true,
                enabled: !_loading,
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _submit(),
                onChanged: (_) {
                  if (_error != null) setState(() => _error = null);
                },
                decoration: _decoration("Name"),
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: 8),
              Text(
                _error!,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.redAccent,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: _loading ? null : _submit,
                style: OutlinedButton.styleFrom(
                  backgroundColor: AppColors.buttonColor,
                  foregroundColor: AppColors.darkTextColor,
                  disabledBackgroundColor: AppColors.disabledButtonColor,
                  disabledForegroundColor: AppColors.darkTextColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(32.0),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 0,
                  ),
                ),
                child: _loading
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        _needsName ? "Confirm" : "Continue",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
