import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';

class CallScreen extends StatefulWidget {
  final String name;
  final String number;

  const CallScreen({
    super.key,
    required this.name,
    required this.number,
  });

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen> {
  @override
  Widget build(BuildContext context) {
    final initials = widget.name.isNotEmpty
        ? widget.name.trim().split(' ').map((e) => e[0]).take(2).join().toUpperCase()
        : '?';

    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: Center(
            child: Column(
              children: [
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
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 36),
                  ),
                ),
                const SizedBox(height: 8),
                if (widget.name.isNotEmpty) ...[
                  Center(
                    child: Text(
                      widget.number,
                      style: const TextStyle(fontSize: 18, color: AppColors.unselectedColor),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                Center(
                  child: Text(
                    "Calling...",
                    style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.mainColor),
                  ),
                ),
                const SizedBox(height: 80),
                
                // Call controls remain the same...
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.buttonSecondaryColor,
                            foregroundColor: AppColors.mainColor,
                            fixedSize: const Size(72.0, 72.0),
                            side: const BorderSide(
                              color: AppColors.lineColor,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(32.0),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: const Icon(Icons.mic_none),
                        ),
                        const SizedBox(width: 32),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.buttonSecondaryColor,
                            foregroundColor: AppColors.mainColor,
                            fixedSize: const Size(72.0, 72.0),
                            side: const BorderSide(
                              color: AppColors.lineColor,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(32.0),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: const Icon(Icons.dialpad),
                        ),
                        const SizedBox(width: 32),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.buttonSecondaryColor,
                            foregroundColor: AppColors.mainColor,
                            fixedSize: const Size(72.0, 72.0),
                            side: const BorderSide(
                              color: AppColors.lineColor,
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(32.0),
                            ),
                            padding: EdgeInsets.zero,
                          ),
                          child: const Icon(Icons.mic_off_outlined),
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
}