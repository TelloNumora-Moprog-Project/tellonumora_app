import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';

import 'dart:ui' as ui;

class ProfileBlur extends StatelessWidget {
  final bool isBlurred;

  const ProfileBlur({super.key, this.isBlurred = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12.0),
      decoration: BoxDecoration(
        color: AppColors.widgetColor,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(color: AppColors.lineColor, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "WHO LOOKED AT YOUR PROFILE",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: AppColors.lineColor,
            ),
          ),
          WidgetDividers.titleDivider,
          Stack(
            children: [
              Column(
                children: [
                  _buildViewerContact("Jane Doe", "723-2042-0624"),
                  _buildViewerContact("Astra Yao", "432-725-5103"),
                  _buildViewerContact("Yi Xuan", "444-888-7777"),
                ],
              ),
              if (isBlurred)
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: BackdropFilter(
                      filter: ui.ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                      child: Container(
                        color: Colors.white.withValues(alpha: 0.25),
                        alignment: Alignment.center,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.lock_outline,
                              size: 32,
                              color: AppColors.mainColor,
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "UPGRADE TO SEE WHO VIEWED YOUR PROFILE",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.mainColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildViewerContact(String contactName, String contactNumber) {
    return Column(
      children: [
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            backgroundColor: AppColors.buttonSecondaryColor,
            foregroundColor: AppColors.mainColor,
            side: const BorderSide(color: AppColors.lineColor, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32.0),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
          ),
          child: ListTile(
            visualDensity: const VisualDensity(vertical: -3),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 0,
            ),
            minVerticalPadding: 0,
            leading: CircleAvatar(
              backgroundColor: AppColors.mainColor,
              child: Text(
                contactName[0],
                style: const TextStyle(color: Colors.white),
              ),
            ),
            title: Text(
              contactName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
              ),
            ),
            subtitle: Text(
              contactNumber,
              style: const TextStyle(color: AppColors.mainColor),
            ),
          ),
        ),
        WidgetDividers.divider,
      ],
    );
  }
}
