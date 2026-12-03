import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tellonumora_app/app_accents.dart';
import 'package:tellonumora_app/providers/message_provider.dart';
import 'package:tellonumora_app/providers/user_provider.dart';
import 'package:tellonumora_app/screens/override_screens/profile_screen.dart';
import 'package:tellonumora_app/screens/start_screen.dart';
import 'package:tellonumora_app/widgets/profile_widgets/user_avatar.dart';

class ChatRoomScreen extends ConsumerStatefulWidget {
  final String phone;

  const ChatRoomScreen({super.key, required this.phone});

  @override
  ConsumerState<ChatRoomScreen> createState() => _ChatRoomScreenState();
}

class _ChatRoomScreenState extends ConsumerState<ChatRoomScreen> {
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (ref.read(currentUserProvider).isEmpty) {
      _redirectToLogin();
      return;
    }
    markConversationRead(ref, widget.phone, true);
  }

  void _redirectToLogin() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const StartScreen()),
        (Route<dynamic> route) => false,
      );
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final myPhone = ref.watch(currentUserProvider);

    final messages = ref.watch(chatMessagesProvider(widget.phone));

    final peer = normalizePhone(widget.phone);
    final peerName = ref.watch(userNameProvider(peer)).value;
    final displayName = (peerName != null && peerName.trim().isNotEmpty)
        ? peerName
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            UserAvatar(phone: peer, radius: 16),
            const SizedBox(width: 10),
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    displayName ?? widget.phone,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  if (displayName != null)
                    Text(
                      peer,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.normal,
                        color: AppColors.unselectedColor,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'View contact',
            icon: const Icon(Icons.person_outline_rounded),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ProfileScreen(
                        name: displayName ?? widget.phone,
                        number: widget.phone,
                      ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: messages.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (items) {
                if (items.isEmpty) {
                  return const Center(child: Text('No messages yet.'));
                }

                return ListView.builder(
                  reverse: true,
                  padding: const EdgeInsets.all(16.0),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    final msg = items[index];
                    final isMe = msg['sender'] == myPhone;
                    final time = (msg['timestamp'] as String).substring(11, 16);

                    return Align(
                      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.symmetric(vertical: 4.0),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14.0,
                          vertical: 10.0,
                        ),
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.75,
                        ),
                        decoration: BoxDecoration(
                          color: isMe ? AppColors.mainColor : AppColors.widgetColor,
                          border: Border.all(color: AppColors.lineColor, width: 1.5),
                          borderRadius: BorderRadius.circular(16.0),
                        ),
                        child: Column(
                          crossAxisAlignment:
                              isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                          children: [
                            Text(
                              msg['content'] as String,
                              style: TextStyle(
                                color: isMe ? AppColors.darkTextColor : AppColors.mainColor,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              time,
                              style: TextStyle(
                                fontSize: 10,
                                color: isMe ? AppColors.widgetColor : AppColors.unselectedColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: "Type a message",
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
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.buttonColor,
                      foregroundColor: AppColors.buttonTextColor,
                    ),
                    icon: const Icon(Icons.send),
                    onPressed: () async {
                      final text = controller.text;
                      controller.clear();
                      await sendMessage(ref, widget.phone, text);
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}