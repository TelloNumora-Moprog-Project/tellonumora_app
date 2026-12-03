import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/providers/user_provider.dart';

class UserAvatar extends ConsumerWidget {
  final String phone;
  final double radius;

  const UserAvatar({super.key, required this.phone, this.radius = 20});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bytes = ref.watch(profilePictureProvider(phone)).value;

    return CircleAvatar(
      radius: radius,
      backgroundColor: AppColors.mainColor,
      backgroundImage: bytes != null ? MemoryImage(bytes) : null,
      child: bytes == null
          ? Icon(Icons.person, color: Colors.white, size: radius * 1.1)
          : null,
    );
  }
}
