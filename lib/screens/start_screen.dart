import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:lottie/lottie.dart';
import 'package:tellonumora_app/main.dart';
import 'package:tellonumora_app/providers/message_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class StartScreen extends ConsumerStatefulWidget {
  const StartScreen({super.key});

  @override
  ConsumerState<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends ConsumerState<StartScreen> {
  final TextEditingController controller1 = TextEditingController();
  final TextEditingController controller2 = TextEditingController();

  @override
  void dispose() {
    controller1.dispose();
    controller2.dispose();
    super.dispose();
  }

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
                          builder: (BuildContext context) {
                            String? errorMessage;

                            return StatefulBuilder(
                              builder:
                                  (
                                    BuildContext context,
                                    StateSetter setModalState,
                                  ) {
                                    return Padding(
                                      padding: EdgeInsets.only(
                                        bottom:
                                            MediaQuery.of(context)
                                                .viewInsets
                                                .bottom +
                                            16,
                                        left: 16,
                                        right: 16,
                                        top: 16,
                                      ),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const SizedBox(height: 24),
                                          const Text(
                                            "Enter your details",
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 24,
                                            ),
                                          ),
                                          const SizedBox(height: 12),
                                          TextField(
                                            controller: controller1,
                                            keyboardType: TextInputType.text,
                                            onChanged: (_) {
                                              if (errorMessage != null) {
                                                setModalState(
                                                  () => errorMessage = null,
                                                );
                                              }
                                            },
                                            decoration: InputDecoration(
                                              hintText: "Name",
                                              hintStyle: TextStyle(
                                                color:
                                                    AppColors.unselectedColor,
                                              ),
                                              filled: true,
                                              fillColor: AppColors
                                                  .buttonSecondaryColor,
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                borderSide: const BorderSide(
                                                  color: AppColors.lineColor,
                                                  width: 1.5,
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          TextField(
                                            controller: controller2,
                                            keyboardType: TextInputType.phone,
                                            onChanged: (_) {
                                              if (errorMessage != null) {
                                                setModalState(
                                                  () => errorMessage = null,
                                                );
                                              }
                                            },
                                            decoration: InputDecoration(
                                              hintText: "Phone number",
                                              hintStyle: TextStyle(
                                                color:
                                                    AppColors.unselectedColor,
                                              ),
                                              filled: true,
                                              fillColor: AppColors
                                                  .buttonSecondaryColor,
                                              border: OutlineInputBorder(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                                borderSide: const BorderSide(
                                                  color: AppColors.lineColor,
                                                  width: 1.5,
                                                ),
                                              ),
                                            ),
                                          ),
                                          if (errorMessage != null) ...[
                                            const SizedBox(height: 8),
                                            Text(
                                              errorMessage!,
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
                                              onPressed: () async {
                                                final name = controller1.text
                                                    .trim();
                                                final phone = controller2.text
                                                    .trim();

                                                if (name.isEmpty) {
                                                  setModalState(() {
                                                    errorMessage = "Please enter your name to continue.";
                                                  });
                                                  return;
                                                }
                                                if (phone.isEmpty) {
                                                  setModalState(() {
                                                    errorMessage = "Please enter your phone number to continue.";
                                                  });
                                                  return;
                                                }

                                                await ref
                                                    .read(
                                                      currentUserNameProvider
                                                          .notifier,
                                                    )
                                                    .setName(name);
                                                await ref
                                                    .read(
                                                      currentUserProvider
                                                          .notifier,
                                                    )
                                                    .setPhone(phone);

                                                if (!context.mounted) return;
                                                Navigator.pushAndRemoveUntil(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        const MainScreen(),
                                                  ),
                                                  (Route<dynamic> route) =>
                                                      false,
                                                );
                                              },
                                              style: OutlinedButton.styleFrom(
                                                backgroundColor:
                                                    AppColors.buttonColor,
                                                foregroundColor:
                                                    AppColors.darkTextColor,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                        32.0,
                                                      ),
                                                ),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 4,
                                                      vertical: 0,
                                                    ),
                                              ),
                                              child: const Text(
                                                "Confirm",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                            );
                          },
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.buttonSecondaryColor,
                        foregroundColor: AppColors.mainColor,
                        side: const BorderSide(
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
