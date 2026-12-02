import 'package:flutter/material.dart';

import '../../app_accents.dart';
import 'tag_chip.dart';

class TagsListView extends StatelessWidget {
  final List<Map<String, dynamic>> tags;
  final Function(String)? onTagDeleted;

  const TagsListView({
    super.key,
    this.tags = const [
      {'label': 'Randy Nicholas', 'count': 5},
      {'label': 'Mas Kurir', 'count': 3},
      {'label': 'Randy Untar', 'count': 2},
      {'label': 'Teman Kampus', 'count': 4},
      {'label': 'Alumni SMA', 'count': 1},
      {'label': 'Anak FTI', 'count': 1},
    ],
    this.onTagDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Total: ${tags.length}',
            style: const TextStyle(
              fontSize: 16.0,
              fontWeight: FontWeight.w600,
              color: AppColors.lineColor,
            ),
          ),
          const SizedBox(height: 14.0),
          Wrap(
            spacing: 8.0,
            runSpacing: 8.0,
            children: tags.map((tagData) {
              final String label = tagData['label'] as String;
              final int? count = tagData['count'] as int?;

              return TagChip(
                label: label,
                count: count,
                onDelete: onTagDeleted != null
                    ? () => onTagDeleted!(label)
                    : null,
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
