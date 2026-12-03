import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/providers/protection_provider.dart';

int? toBlacklistNumber(String phone) {
  String digits = phone.replaceAll(RegExp(r'[^0-9]'), '');
  if (digits.startsWith('62')) {
    digits = '0${digits.substring(2)}';
  }
  if (digits.isEmpty) return null;
  return int.tryParse(digits);
}

final isBlockedProvider = Provider.family<bool, String>((ref, phone) {
  final number = toBlacklistNumber(phone);
  if (number == null) return false;
  return ref.watch(protectionProvider).blacklists.contains(number);
});

Future<String?> blockNumber(WidgetRef ref, String phone) async {
  final number = toBlacklistNumber(phone);
  if (number == null) return 'Number is not valid';

  final current = ref.read(protectionProvider).blacklists;
  if (current.contains(number)) return null;

  await ref
      .read(protectionProvider.notifier)
      .updateBlacklist([...current, number]);
  return null;
}

Future<void> unblockNumber(WidgetRef ref, String phone) async {
  final number = toBlacklistNumber(phone);
  if (number == null) return;

  final current = ref.read(protectionProvider).blacklists;
  await ref
      .read(protectionProvider.notifier)
      .updateBlacklist(current.where((n) => n != number).toList());
}
