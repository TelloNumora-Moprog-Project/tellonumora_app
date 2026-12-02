import 'package:flutter/material.dart';
import '../../app_accents.dart';

class HiddenTagsContainer extends StatelessWidget {
  final List<String> hiddenTags;
  final Function(String)? onRestoreTag;

  const HiddenTagsContainer({
    super.key,
    this.hiddenTags = const [
      'Gamer',
      'Crazy Rich',
      'Suka Pinjol',
    ],
    this.onRestoreTag,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: AppColors.widgetColor,
        borderRadius: BorderRadius.circular(20.0),
        border: Border.all(
          color: AppColors.lineColor,
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(
                    Icons.visibility_off_rounded,
                    size: 18.0,
                    color: AppColors.lineColor,
                  ),
                  SizedBox(width: 8.0),
                  Text(
                    'Hidden Tags',
                    style: TextStyle(
                      fontSize: 16.0,
                      fontWeight: FontWeight.bold,
                      color: AppColors.lineColor,
                    ),
                  ),
                ],
              ),
              Text(
                'Total: ${hiddenTags.length}',
                style: const TextStyle(
                  fontSize: 12.0,
                  fontWeight: FontWeight.w600,
                  color: AppColors.lineColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14.0),
          if (hiddenTags.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                'Tidak ada tag yang disembunyikan.',
                style: TextStyle(
                  fontSize: 13.0,
                  color: AppColors.unselectedColor,
                  fontStyle: FontStyle.italic,
                ),
              ),
            )
          else
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: hiddenTags.map((tagLabel) {
                return Chip(
                  backgroundColor: AppColors.elementBackgroundColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20.0),
                    side: const BorderSide(
                      color: AppColors.lineColor,
                      width: 1.5,
                    ),
                  ),
                  avatar: const Icon(
                    Icons.restore_rounded,
                    size: 16.0,
                    color: AppColors.lineColor,
                  ),
                  label: Text(
                    tagLabel,
                    style: const TextStyle(
                      fontSize: 13.0,
                      fontWeight: FontWeight.w600,
                      color: AppColors.lineColor,
                    ),
                  ),
                  deleteIcon: onRestoreTag != null
                      ? const Icon(
                          Icons.add_circle_outline_rounded,
                          size: 18.0,
                          color: AppColors.lineColor,
                        )
                      : null,
                  onDeleted: onRestoreTag != null ? () => onRestoreTag!(tagLabel) : null,
                );
              }).toList(),
            ),
        ],
      ),
    );
  }
}