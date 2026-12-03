import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_accents.dart';
import '../widgets/profile_widgets/profile_avatar.dart';
import '../widgets/profile_widgets/tags_list_view.dart';
import 'override_screens/settings_screen.dart';
import 'override_screens/subscription_screen.dart';

import 'package:tellonumora_app/screens/start_screen.dart';

import 'notifications_screen.dart';
import '../screens/ratings_review.dart';
import 'who_viewed_profile_screen.dart';

import 'package:tellonumora_app/providers/message_provider.dart';
import 'package:tellonumora_app/providers/tag_provider.dart';
import 'package:tellonumora_app/providers/notification_provider.dart';

class MenuScreen extends ConsumerWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userPhone = ref.watch(currentUserProvider);
    final userName = ref.watch(currentUserNameProvider);

    return SafeArea(
      top: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
        children: [
          ProfileAvatarHeader(
            name: userName.isNotEmpty ? userName : 'User Name',
            phone: userPhone.isNotEmpty ? userPhone : 'Phone Number',
          ),
          const SizedBox(height: 20),
          _buildSummaryCards(context, ref),
          const SizedBox(height: 16),

          _buildMenuGroup([
            _MenuItem(
              icon: Icons.notifications_none_outlined,
              title: 'Notifications',
              hasNotificationDot: ref.watch(hasUnreadNotificationsProvider),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NotificationsScreen(),
                  ),
                );
              },
            ),
            _MenuItem(
              icon: Icons.bookmark_border_outlined,
              title: 'Subscriptions',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SubscriptionScreen(
                      showProfileBlur: false,
                      showPlans: true,
                    ),
                  ),
                );
              },
            ),
            _MenuItem(
              icon: Icons.star_outline_rounded,
              title: 'Ratings and Reviews',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RatingsReviewsScreen(),
                  ),
                );
              },
            ),
            _MenuItem(
              icon: Icons.visibility_outlined,
              title: 'Who Viewed my Profile',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SubscriptionScreen(
                      showProfileBlur: true,
                      showPlans: false,
                    ),
                  ),
                );
              },
            ),
            _MenuItem(
              icon: Icons.settings_outlined,
              title: 'Settings',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SettingsScreen(),
                  ),
                );
              },
            ),
            _MenuItem(
              icon: Icons.logout_rounded,
              title: 'Log Out',
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (BuildContext context) {
                    return SafeArea(
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.only(
                            bottom:
                                MediaQuery.of(context).viewInsets.bottom + 16,
                            left: 16,
                            right: 16,
                            top: 16,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                            SizedBox(height: 24),
                            Text(
                              "Are you sure you want to log out?",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                              ),
                            ),
                            SizedBox(height: 12),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton(
                                    onPressed: () async {
                                      await ref
                                          .read(
                                            currentUserNameProvider.notifier,
                                          )
                                          .clearName();
                                      await ref
                                          .read(currentUserProvider.notifier)
                                          .clearPhone();

                                      if (!context.mounted) return;
                                      Navigator.pushAndRemoveUntil(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              const StartScreen(),
                                        ),
                                        (Route<dynamic> route) => false,
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor:
                                          AppColors.buttonSecondaryColor,
                                      foregroundColor: AppColors.mainColor,
                                      side: BorderSide(
                                        color: AppColors.lineColor,
                                        width: 1.5,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          32.0,
                                        ),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 0,
                                      ),
                                    ),
                                    child: Text(
                                      "Yes",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 6),
                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor:
                                          AppColors.dangerBackgroundColor,
                                      foregroundColor:
                                          AppColors.dangerLineColor,
                                      side: BorderSide(
                                        color: AppColors.dangerLineColor,
                                        width: 1.5,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          32.0,
                                        ),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 0,
                                      ),
                                    ),
                                    child: Text(
                                      "No",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    );
                  },
                );
              },
            ),
          ]),
          const SizedBox(height: 24),
        ],
      ),
      ),
    );
  }

  Widget _buildSummaryCards(BuildContext context, WidgetRef ref) {
    final myPhone = ref.watch(currentUserProvider);
    final tagCount = ref.watch(tagCountProvider(myPhone));
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: AppColors.widgetColor,
                isScrollControlled: true,
                builder: (context) => SafeArea(
                  child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Consumer(
                          builder: (context, ref, _) {
                            final rows =
                                ref
                                    .watch(tagsForPhoneProvider(myPhone))
                                    .value ??
                                <Map<String, Object?>>[];
                            return TagsListView(
                              tags: rows
                                  .map((r) => Map<String, dynamic>.from(r))
                                  .toList(),
                            );
                          },
                        ),
                        SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: () => Navigator.pop(context),
                            style: FilledButton.styleFrom(
                              backgroundColor: AppColors.buttonColor,
                              foregroundColor: AppColors.buttonTextColor,
                            ),
                            child: Text(
                              'Close',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  ),
                ),
              );
            },
            borderRadius: BorderRadius.circular(20),
            child: Container(
              height: 100,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.buttonColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.buttonColor, width: 1.5),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '#$tagCount',
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.buttonTextColor,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'MY TAGS',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                      color: AppColors.buttonTextColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SubscriptionScreen(
                    showProfileBlur: true,
                    showPlans: false,
                  ),
                ),
              );
            },
            child: Container(
              height: 100,
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.buttonColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.buttonColor, width: 1.5),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.bar_chart_rounded,
                    size: 32,
                    color: AppColors.buttonTextColor,
                  ),
                  SizedBox(height: 4),
                  Text(
                    'MY PROFILE SUMMARY',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                      color: AppColors.buttonTextColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuGroup(List<_MenuItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.buttonSecondaryColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.lineColor, width: 1.5),
      ),
      child: Column(
        children: List.generate(items.length, (index) {
          final item = items[index];
          final isLast = index == items.length - 1;

          return Column(
            children: [
              ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 2,
                ),
                leading: Icon(item.icon, color: AppColors.mainColor, size: 22),
                title: Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.mainColor,
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (item.hasNotificationDot) ...[
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: Colors.redAccent,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: AppColors.mainColor,
                      size: 18,
                    ),
                  ],
                ),
                onTap: item.onTap,
              ),
              if (!isLast)
                Divider(
                  height: 1,
                  thickness: 1,
                  color: AppColors.lineColor,
                  indent: 16,
                  endIndent: 16,
                ),
            ],
          );
        }),
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final bool hasNotificationDot;
  final VoidCallback onTap;

  _MenuItem({
    required this.icon,
    required this.title,
    this.hasNotificationDot = false,
    required this.onTap,
  });
}
