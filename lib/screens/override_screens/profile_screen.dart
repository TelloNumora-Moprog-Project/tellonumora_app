import 'package:flutter/material.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/screens/override_screens/call_screen.dart';
import 'package:tellonumora_app/screens/override_screens/chat_room_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/providers/tag_provider.dart';
import 'package:tellonumora_app/providers/block_provider.dart';
import 'package:tellonumora_app/widgets/profile_widgets/phone_tags_wrap.dart';
import 'package:tellonumora_app/screens/override_screens/tags_screen.dart';

class ProfileScreen extends ConsumerWidget {
  final String name;
  final String number;

  const ProfileScreen({super.key, required this.name, required this.number});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBlocked = ref.watch(isBlockedProvider(number));
    final initials = name.isNotEmpty
        ? name.trim().split(' ').map((e) => e[0]).take(2).join().toUpperCase()
        : '?';

    return Scaffold(
      appBar: AppBar(title: const Text("")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20.0),
          child: Center(
            child: ListView(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.mainColor,
                  radius: 60,
                  child: Text(
                    initials,
                    style: const TextStyle(color: Colors.white, fontSize: 40),
                  ),
                ),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    name,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.mainColor,
                    ),
                  ),
                ),
                Center(
                  child: Text(
                    number,
                    style: TextStyle(fontSize: 16, color: AppColors.mainColor),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  CallScreen(name: name, number: number),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.buttonSecondaryColor,
                          foregroundColor: AppColors.mainColor,
                          side: const BorderSide(
                            color: AppColors.lineColor,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(32.0),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 0,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.call_outlined,
                              color: AppColors.mainColor,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Call",
                              style: TextStyle(
                                color: AppColors.mainColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              // Passes the correct phone number to ChatRoomScreen
                              builder: (context) =>
                                  ChatRoomScreen(phone: number),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.buttonSecondaryColor,
                          foregroundColor: AppColors.mainColor,
                          side: const BorderSide(
                            color: AppColors.lineColor,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(32.0),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 0,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.message_outlined,
                              color: AppColors.mainColor,
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "Message",
                              style: TextStyle(
                                color: AppColors.mainColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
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
                        "TAGS",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: AppColors.lineColor,
                        ),
                      ),
                      WidgetDividers.titleDivider,
                      ClipRect(
                        child: SizedBox(
                          height: 100,
                          child: PhoneTagsWrap(phone: number),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: TextButton(
                          style: TextButton.styleFrom(
                            backgroundColor: AppColors.buttonColor,
                            foregroundColor: AppColors.buttonTextColor,
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16.0),
                            ),
                          ),
                          child: const Text("SHOW ALL TAGS"),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    TagsScreen(phone: number, title: 'TAGS'),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(12.0),
                  decoration: BoxDecoration(
                    color: AppColors.widgetColor,
                    borderRadius: BorderRadius.circular(20.0),
                    border: Border.all(color: AppColors.lineColor, width: 1.5),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        children: [
                          Text(
                            "ACTIONS",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: AppColors.lineColor,
                            ),
                          ),
                          WidgetDividers.titleDivider,
                          OutlinedButton(
                            onPressed: () async {
                              final controller = TextEditingController();
                              final label = await showDialog<String>(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('Add a Tag'),
                                  content: TextField(
                                    controller: controller,
                                    autofocus: true,
                                    decoration: const InputDecoration(
                                      prefixText: '#',
                                      hintText: 'tag',
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(ctx),
                                      child: const Text('Cancel'),
                                    ),
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(ctx, controller.text),
                                      child: const Text('Add'),
                                    ),
                                  ],
                                ),
                              );
                              if (label == null) return;

                              final error = await addTag(ref, number, label);
                              if (error != null && context.mounted) {
                                ScaffoldMessenger.of(
                                  context,
                                ).showSnackBar(SnackBar(content: Text(error)));
                              }
                            },
                            style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.buttonSecondaryColor,
                              foregroundColor: AppColors.mainColor,
                              side: const BorderSide(
                                color: AppColors.lineColor,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(32.0),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 0,
                              ),
                            ),
                            child: Row(
                              children: [
                                const SizedBox(width: 8),
                                Icon(
                                  Icons.add,
                                  color: AppColors.mainColor,
                                  size: 24,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "Add a Tag",
                                  style: TextStyle(
                                    color: AppColors.mainColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.buttonSecondaryColor,
                              foregroundColor: AppColors.mainColor,
                              side: const BorderSide(
                                color: AppColors.lineColor,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(32.0),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 0,
                              ),
                            ),
                            child: Row(
                              children: [
                                const SizedBox(width: 8),
                                Icon(
                                  Icons.create_outlined,
                                  color: AppColors.mainColor,
                                  size: 24,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  "Edit this Contact",
                                  style: TextStyle(
                                    color: AppColors.mainColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          OutlinedButton(
                            onPressed: () async {
                              if (isBlocked) {
                                await unblockNumber(ref, number);
                                if (context.mounted) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('${name.isNotEmpty ? name : number} has been unblocked')),
                                  );
                                }
                                return;
                              }

                              final confirm = await showDialog<bool>(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  title: const Text('Block this Contact?'),
                                  content: Text(
                                    '$number will be added to your blacklist.',
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(ctx, false),
                                      child: const Text('Cancel'),
                                    ),
                                    TextButton(
                                      onPressed: () => Navigator.pop(ctx, true),
                                      child: const Text(
                                        'Block',
                                        style: TextStyle(
                                          color: AppColors.dangerColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                              if (confirm != true) return;

                              final error = await blockNumber(ref, number);
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(error ?? '${name.isNotEmpty ? name : number} has been blocked'),
                                  ),
                                );
                              }
                            },
                            style: OutlinedButton.styleFrom(
                              backgroundColor: AppColors.dangerBackgroundColor,
                              foregroundColor: AppColors.dangerColor,
                              side: const BorderSide(
                                color: AppColors.dangerLineColor,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(32.0),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 0,
                              ),
                            ),
                            child: Row(
                              children: [
                                const SizedBox(width: 8),
                                Icon(
                                  isBlocked ? Icons.lock_open_outlined : Icons.block_outlined,
                                  color: AppColors.dangerColor,
                                  size: 24,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  isBlocked ? "Unblock this Contact" : "Block this Contact",
                                  style: TextStyle(
                                    color: AppColors.dangerColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      WidgetDividers.divider,
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
