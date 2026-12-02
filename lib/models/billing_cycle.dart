import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

enum SubOpt { monthly, yearly, lifetime }

String getSubscriptionOption(SubOpt subs) {
  switch (subs) {
    case SubOpt.monthly:
      return 'Rp 29.000';
    case SubOpt.yearly:
      return 'Rp 249.000';
    case SubOpt.lifetime:
      return 'Rp 2.490.000';
  }
}

final subscriptionProvider = StateProvider((_) => SubOpt.monthly);

final subscriptionSelector = Provider<String>((ref) {
  final selectedsubs = ref.watch(subscriptionProvider);
  return getSubscriptionOption(selectedsubs);
});
