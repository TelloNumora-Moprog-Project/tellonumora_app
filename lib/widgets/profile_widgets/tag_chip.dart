import 'package:flutter/material.dart';

import '../../app_accents.dart';

class TagChip extends StatelessWidget {
  final String label;
  final int? count;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const TagChip({
    super.key,
    required this.label,
    this.count,
    this.onTap,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: AppColors.buttonSecondaryColor,
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(color: AppColors.lineColor, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 13.0,
                fontWeight: FontWeight.w600,
                color: AppColors.lineColor,
              ),
            ),
            if (count != null) ...[
              const SizedBox(width: 6.0),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 6.0,
                  vertical: 2.0,
                ),
                decoration: BoxDecoration(
                  color: AppColors.buttonColor,
                  borderRadius: BorderRadius.circular(10.0),
                  border: Border.all(color: AppColors.lineColor, width: 1.5),
                ),
                child: Text(
                  '$count',
                  style: const TextStyle(
                    fontSize: 11.0,
                    fontWeight: FontWeight.bold,
                    color: AppColors.buttonTextColor,
                  ),
                ),
              ),
            ],
            if (onDelete != null) ...[
              const SizedBox(width: 6.0),
              GestureDetector(
                onTap: onDelete,
                child: const Icon(
                  Icons.close_rounded,
                  size: 16.0,
                  color: AppColors.lineColor,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
