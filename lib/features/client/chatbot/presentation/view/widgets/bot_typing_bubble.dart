import 'package:fixon/features/client/chatbot/presentation/view/widgets/chat_bot_avatar.dart';
import 'package:fixon/features/client/chatbot/presentation/view/widgets/typing_dots_indicator.dart';
import 'package:flutter/material.dart';

class BotTypingBubble extends StatelessWidget {
  const BotTypingBubble({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFFF5F5F5),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(4),
              ),
            ),
            child: const TypingDotsIndicator(),
          ),
          const SizedBox(width: 8),

          const ChatBotAvatar(),
        ],
      ),
    );
  }
}
