import 'package:flutter/material.dart';
import '../app_accents.dart';
import '../widgets/profile_widgets/profile_avatar.dart';
import '../widgets/profile_widgets/tags_list_view.dart';
import 'override_screens/subscription_screen.dart';
import '../widgets/profile_widgets/hidden_tags_container.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          const ProfileAvatarHeader(),
          const SizedBox(height: 20),
          _buildSummaryCards(context),
          const SizedBox(height: 16),
          
          _buildMenuGroup([
            _MenuItem(
              icon: Icons.notifications_none_outlined,
              title: 'Notifications',
              hasNotificationDot: true,
              onTap: () {},
            ),
            _MenuItem(
              icon: Icons.card_membership_outlined,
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
              onTap: () {},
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
              onTap: () {},
            ),
            _MenuItem(
              icon: Icons.logout_rounded,
              title: 'Log Out',
              onTap: () {},
            ),
          ]),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _buildSummaryCards(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            // <-- KODE BARU DITARUH DI SINI
            onTap: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.transparent,
                isScrollControlled: true,
                builder: (context) => const SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TagsListView(),
                        SizedBox(height: 12),
                        HiddenTagsContainer(), // <-- Panggil di sini untuk tes
                      ],
                    ),
                  ),
                ),
              );
            },
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.buttonColor,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.buttonColor, width: 1.5),
              ),
              child: const Column(
                children: [
                  Text(
                    '#16',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.buttonTextColor,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'MY TAGS',
                    style: TextStyle(
                      fontSize: 11,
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
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.buttonColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.buttonColor, width: 1.5),
            ),
            child: const Column(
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
                leading: Icon(
                  item.icon,
                  color: AppColors.mainColor,
                  size: 22,
                ),
                title: Text(
                  item.title,
                  style: const TextStyle(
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
                    const Icon(
                      Icons.arrow_forward_rounded,
                      color: AppColors.mainColor,
                      size: 18,
                    ),
                  ],
                ),
                onTap: item.onTap,
              ),
              if (!isLast)
                const Divider(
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