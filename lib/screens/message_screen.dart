import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/providers/message_provider.dart';
import 'package:tellonumora_app/providers/user_provider.dart';
import 'package:tellonumora_app/screens/override_screens/chat_room_screen.dart';
import 'package:tellonumora_app/widgets/essentials_widgets/search.dart';
import 'package:tellonumora_app/widgets/profile_widgets/user_avatar.dart';

class MessageScreen extends StatelessWidget {
  const MessageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 16.0, right: 16.0),
      child: Column(
        children: [
          const ContactSearch(),
          const SizedBox(height: 20),
          const Expanded(child: MainMessage()),
        ],
      ),
    );
  }
}

class MainMessage extends ConsumerStatefulWidget {
  const MainMessage({super.key});

  @override
  ConsumerState<MainMessage> createState() => _MainMessageState();
}

class _MainMessageState extends ConsumerState<MainMessage> {
  static const filters = ['All', 'Unread', 'Read'];
  String selectedFilter = 'All';

  @override
  Widget build(BuildContext context) {
    final conversations = ref.watch(conversationsProvider);

    return ClipRRect(
      borderRadius: BorderRadius.circular(20.0),
      child: Container(
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: AppColors.widgetColor,
          borderRadius: BorderRadius.circular(20.0),
          border: Border.all(color: AppColors.lineColor, width: 1.5),
        ),
        child: Column(
          children: [
            Text(
              "MESSAGES",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
                color: AppColors.lineColor,
              ),
            ),
            WidgetDividers.titleDivider,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: filters.map((label) {
                final isSelected = selectedFilter == label;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text(label),
                    selected: isSelected,
                    showCheckmark: false,
                    selectedColor: AppColors.mainColor,
                    backgroundColor: AppColors.buttonSecondaryColor,
                    side: BorderSide(color: AppColors.lineColor, width: 1.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    labelStyle: TextStyle(
                      color: isSelected ? Colors.white : AppColors.mainColor,
                      fontWeight: FontWeight.bold,
                    ),
                    onSelected: (_) {
                      setState(() => selectedFilter = label);
                    },
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: conversations.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (e, _) => Center(child: Text('Error: $e')),
                data: (items) {
                  final filtered = items.where((item) {
                    if (selectedFilter == 'Unread') return item['is_unread'] == true;
                    if (selectedFilter == 'Read') return item['is_unread'] == false;
                    return true;
                  }).toList();

                  if (filtered.isEmpty) {
                    return const Center(child: Text('No messages yet.'));
                  }

                  return ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      final peer = item['peer'] as String;
                      final content = item['content'] as String;
                      final isMe = item['is_me'] as bool;
                      final isUnread = item['is_unread'] as bool? ?? false;
                      final time = (item['timestamp'] as String).substring(11, 16);

                      return _ConversationTile(
                        peer: peer,
                        content: content,
                        isMe: isMe,
                        isUnread: isUnread,
                        time: time,
                      );
                    },
                  );
                },
              ),
            ),
            WidgetDividers.bottomDivider,
            SizedBox(
              width: double.infinity,
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: AppColors.buttonColor,
                  foregroundColor: AppColors.buttonTextColor,
                  textStyle: const TextStyle(fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                ),
                child: const Text("NEW MESSAGE"),
                onPressed: () {
                  final controller = TextEditingController();
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (BuildContext sheetContext) {
                      String? errorMessage;

                      return StatefulBuilder(
                        builder: (BuildContext modalContext, StateSetter setModalState) {
                          return Padding(
                            padding: EdgeInsets.only(
                              bottom: MediaQuery.of(modalContext).viewInsets.bottom + 16,
                              left: 16,
                              right: 16,
                              top: 16,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(height: 12),
                                const Text(
                                  "Enter recipient number",
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                                ),
                                const SizedBox(height: 12),
                                TextField(
                                  controller: controller,
                                  keyboardType: TextInputType.phone,
                                  onChanged: (_) {
                                    if (errorMessage != null) {
                                      setModalState(() => errorMessage = null);
                                    }
                                  },
                                  decoration: InputDecoration(
                                    hintText: "e.g. 0812-3456-7890",
                                    hintStyle: TextStyle(color: AppColors.unselectedColor),
                                    filled: true,
                                    fillColor: AppColors.buttonSecondaryColor,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(20),
                                      borderSide: BorderSide(
                                        color: AppColors.lineColor,
                                        width: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                                if (errorMessage != null) ...[
                                  const SizedBox(height: 8),
                                  Text(
                                    errorMessage!,
                                    style: const TextStyle(
                                      color: Colors.redAccent,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 12),
                                SizedBox(
                                  width: double.infinity,
                                  child: OutlinedButton(
                                    onPressed: () {
                                      final phone = normalizePhone(controller.text);
                                      if (phone.isEmpty) {
                                        setModalState(() {
                                          errorMessage = "Please enter a phone number.";
                                        });
                                        return;
                                      }
                                      if (phone == ref.read(currentUserProvider)) {
                                        setModalState(() {
                                          errorMessage = "You cannot message your own number.";
                                        });
                                        return;
                                      }
                                      Navigator.pop(sheetContext);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ChatRoomScreen(phone: phone),
                                        ),
                                      );
                                    },
                                    style: OutlinedButton.styleFrom(
                                      backgroundColor: AppColors.buttonSecondaryColor,
                                      foregroundColor: AppColors.mainColor,
                                      side: BorderSide(color: AppColors.lineColor, width: 1.5),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(32.0),
                                      ),
                                    ),
                                    child: const Text(
                                      "Start Chat",
                                      style: TextStyle(fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ConversationTile extends ConsumerWidget {
  final String peer;
  final String content;
  final bool isMe;
  final bool isUnread;
  final String time;

  const _ConversationTile({
    required this.peer,
    required this.content,
    required this.isMe,
    required this.isUnread,
    required this.time,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(userNameProvider(peer)).value;
    final displayName = (name != null && name.trim().isNotEmpty) ? name : peer;

    return Column(
      children: [
        OutlinedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ChatRoomScreen(phone: peer),
              ),
            );
          },
          style: OutlinedButton.styleFrom(
            backgroundColor: AppColors.buttonSecondaryColor,
            foregroundColor: AppColors.mainColor,
            side: BorderSide(color: AppColors.lineColor, width: 1.5),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32.0),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 0),
          ),
          child: ListTile(
            visualDensity: const VisualDensity(vertical: -3),
            contentPadding: const EdgeInsets.only(left: 16, right: 4),
            minVerticalPadding: 0,
            leading: UserAvatar(phone: peer),
            title: Text(
              displayName,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.mainColor,
              ),
            ),
            subtitle: Text(
              isMe ? 'You: $content' : content,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.mainColor,
                fontWeight: isUnread ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      time,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.mainColor,
                        fontSize: 12,
                      ),
                    ),
                    if (isUnread) ...[
                      const SizedBox(height: 4),
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: AppColors.mainColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                  ],
                ),
                PopupMenuButton<String>(
                  icon: Icon(
                    Icons.more_vert,
                    color: AppColors.mainColor,
                    size: 20,
                  ),
                  onSelected: (_) async {
                    await markConversationRead(ref, peer, isUnread);
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'toggle',
                      child: Text(isUnread ? 'Mark as Read' : 'Mark as Unread'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        WidgetDividers.divider,
      ],
    );
  }
}
