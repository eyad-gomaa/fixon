import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/chatbot/data/models/chat_message_model.dart';
import 'package:fixon/features/client/chatbot/presentation/manager/chatbot_cubit.dart';
import 'package:fixon/features/client/chatbot/presentation/view/widgets/bot_message_bubble.dart';
import 'package:fixon/features/client/chatbot/presentation/view/widgets/bot_typing_bubble.dart';
import 'package:fixon/features/client/chatbot/presentation/view/widgets/chat_date_header.dart';
import 'package:fixon/features/client/chatbot/presentation/view/widgets/user_message_bubble.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatMessagesList extends StatelessWidget {
  const ChatMessagesList({super.key, required this.scrollController});

  final ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ChatbotCubit, ChatbotState>(
      listener: (context, state) {
        if (state.sendStatus == CubitState.success ||
            state.sendStatus == CubitState.error) {
          _scrollToBottom();
        }
      },
      builder: (context, state) {
        final messages = state.messages;
        final isLoading = state.sendStatus == CubitState.loading;
        final itemCount = messages.length + 1 + (isLoading ? 1 : 0);

        return ListView.builder(
          controller: scrollController,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          itemCount: itemCount,
          itemBuilder: (context, index) {
            // date header
            if (index == 0) {
              return ChatDateHeader(
                time: messages.isNotEmpty
                    ? messages.first.time
                    : DateTime.now(),
              );
            }

            final msgIndex = index - 1;

            // typing indicator
            if (isLoading && msgIndex == messages.length) {
              return const BotTypingBubble();
            }

            final message = messages[msgIndex];
            final isLastBot =
                message.sender == MessageSender.bot &&
                msgIndex == messages.length - 1 &&
                state.sendStatus == CubitState.success;

            return message.sender == MessageSender.bot
                ? BotMessageBubble(message: message, animate: isLastBot)
                : UserMessageBubble(message: message);
          },
        );
      },
    );
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }
}
