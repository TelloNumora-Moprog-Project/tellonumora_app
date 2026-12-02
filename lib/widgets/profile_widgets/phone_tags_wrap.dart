import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/providers/tag_provider.dart';
import 'tag_chip.dart';

class PhoneTagsWrap extends ConsumerWidget {
  final String phone;
  final String emptyText;
  const PhoneTagsWrap({
    super.key,
    required this.phone,
    this.emptyText = 'No tag for this user',
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tagsAsync = ref.watch(tagsForPhoneProvider(phone));

    return tagsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, s) => Text('Gagal memuat tag: $e'),
      data: (rows) {
        if (rows.isEmpty) return Center(child: Text(emptyText));
        return Wrap(
          spacing: 4,
          runSpacing: 4,
          children: rows
              .map((r) => TagChip(
                    label: '#${r['label']}',
                    count: r['count'] as int,
                  ))
              .toList(),
        );
      },
    );
  }
}