import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';

bool showKeypad = false;

String enteredDigits = '';

class CallScreen extends StatefulWidget {
  final String name;
  final String number;

  const CallScreen({super.key, required this.name, required this.number});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  bool isMuted = false;
  bool isSpeakerOn = false;

  @override
  Widget build(BuildContext context) {
    final initials = widget.name.isNotEmpty
        ? widget.name
              .trim()
              .split(' ')
              .map((e) => e[0])
              .take(2)
              .join()
              .toUpperCase()
        : '?';

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 60),
                CircleAvatar(
                  backgroundColor: AppColors.mainColor,
                  radius: 60,
                  child: Text(
                    initials,
                    style: const TextStyle(color: Colors.white, fontSize: 40),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    widget.name.isEmpty ? widget.number : widget.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 36,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                if (widget.name.isNotEmpty) ...[
                  Center(
                    child: Text(
                      widget.number,
                      style: const TextStyle(
                        fontSize: 18,
                        color: AppColors.unselectedColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                Center(
                  child: Text(
                    "Calling...",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColor,
                    ),
                  ),
                ),
                if (showKeypad) ...[
                  _buildCallKeypad(),
                  const SizedBox(height: 20),
                ] else
                  const SizedBox(height: 80),

                // Call controls remain the same...
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton(
                          onPressed: () {
                            setState(() {
                              isMuted = !isMuted;
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: isMuted
                                ? AppColors.mainColor
                                : AppColors.buttonSecondaryColor,
                            foregroundColor: isMuted
                                ? Colors.white
                                : AppColors.mainColor,
                            fixedSize: const Size(72, 72),
                            side: const BorderSide(
                              color: AppColors.lineColor,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(32),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: Icon(isMuted ? Icons.mic_off : Icons.mic_none),
                        ),
                        const SizedBox(width: 32),
                        OutlinedButton(
                          onPressed: () {
                            setState(() {
                              showKeypad = !showKeypad;
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: showKeypad
                                ? AppColors.mainColor
                                : AppColors.buttonSecondaryColor,
                            foregroundColor: showKeypad
                                ? Colors.white
                                : AppColors.mainColor,
                            fixedSize: const Size(72, 72),
                            side: const BorderSide(
                              color: AppColors.lineColor,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(32),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: const Icon(Icons.dialpad),
                        ),
                        const SizedBox(width: 32),
                        OutlinedButton(
                          onPressed: () {
                            setState(() {
                              isSpeakerOn = !isSpeakerOn;
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            backgroundColor: isSpeakerOn
                                ? AppColors.mainColor
                                : AppColors.buttonSecondaryColor,
                            foregroundColor: isSpeakerOn
                                ? Colors.white
                                : AppColors.mainColor,
                            fixedSize: const Size(72, 72),
                            side: const BorderSide(
                              color: AppColors.lineColor,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(32),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: Icon(
                            isSpeakerOn
                                ? Icons.volume_up
                                : Icons.volume_up_outlined,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.dangerBackgroundColor,
                            foregroundColor: AppColors.dangerLineColor,
                            fixedSize: const Size(72.0, 72.0),
                            side: const BorderSide(
                              color: AppColors.dangerLineColor,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(32.0),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: const Icon(Icons.call_end_outlined),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCallKeypad() {
    const keys = [
      {'digit': '1', 'letters': ''},
      {'digit': '2', 'letters': 'ABC'},
      {'digit': '3', 'letters': 'DEF'},
      {'digit': '4', 'letters': 'GHI'},
      {'digit': '5', 'letters': 'JKL'},
      {'digit': '6', 'letters': 'MNO'},
      {'digit': '7', 'letters': 'PQRS'},
      {'digit': '8', 'letters': 'TUV'},
      {'digit': '9', 'letters': 'WXYZ'},
      {'digit': '*', 'letters': ''},
      {'digit': '0', 'letters': '+'},
      {'digit': '#', 'letters': ''},
    ];

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          enteredDigits.isEmpty ? 'Keypad' : enteredDigits,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.mainColor,
          ),
        ),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 1.5,
          mainAxisSpacing: 8,
          crossAxisSpacing: 12,
          children: keys.map((key) {
            return OutlinedButton(
              onPressed: () {
                setState(() {
                  enteredDigits += key['digit']!;
                });
              },
              style: OutlinedButton.styleFrom(
                backgroundColor: AppColors.widgetColor,
                foregroundColor: AppColors.mainColor,
                side: const BorderSide(color: AppColors.lineColor, width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                padding: EdgeInsets.zero,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    key['digit']!,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (key['letters']!.isNotEmpty)
                    Text(key['letters']!, style: const TextStyle(fontSize: 10)),
                ],
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 8),
        IconButton(
          onPressed: enteredDigits.isEmpty
              ? null
              : () {
                  setState(() {
                    enteredDigits = enteredDigits.substring(
                      0,
                      enteredDigits.length - 1,
                    );
                  });
                },
          icon: const Icon(Icons.backspace_outlined),
          color: AppColors.mainColor,
        ),
      ],
    );
  }
}
