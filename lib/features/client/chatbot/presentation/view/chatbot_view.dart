import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/services/service_locator.dart';
import 'package:fixon/features/client/chatbot/data/repos/chatbot_repo.dart';
import 'package:fixon/features/client/chatbot/presentation/manager/chatbot_cubit.dart';
import 'package:fixon/features/client/chatbot/presentation/view/widgets/chat_input_bar.dart';
import 'package:fixon/features/client/chatbot/presentation/view/widgets/chat_messages_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatbotView extends StatelessWidget {
  const ChatbotView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ChatbotCubit(chatbotRepo: getIt<ChatbotRepo>()),
      child: const _ChatbotViewBody(),
    );
  }
}

class _ChatbotViewBody extends StatefulWidget {
  const _ChatbotViewBody();

  @override
  State<_ChatbotViewBody> createState() => _ChatbotViewBodyState();
}

class _ChatbotViewBodyState extends State<_ChatbotViewBody> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;
    _textController.clear();
    context.read<ChatbotCubit>().sendMessage(text);
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.white,
      appBar: AppBar(
        backgroundColor: ColorManager.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'chatbot_title'.tr(),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ChatMessagesList(scrollController: _scrollController),
          ),
          ChatInputBar(controller: _textController, onSend: _sendMessage),
        ],
      ),
    );
  }
}
