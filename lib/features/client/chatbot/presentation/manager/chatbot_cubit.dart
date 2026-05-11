import 'package:easy_localization/easy_localization.dart';
import 'package:fixon/core/utiles/cubit/cubit_states.dart';
import 'package:fixon/features/client/chatbot/data/models/chat_message_model.dart';
import 'package:fixon/features/client/chatbot/data/repos/chatbot_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'chatbot_state.dart';

class ChatbotCubit extends Cubit<ChatbotState> {
  ChatbotCubit({required this.chatbotRepo}) : super(ChatbotState()) {
    _initWelcomeMessage();
  }

  final ChatbotRepo chatbotRepo;

  final List<ChatMessageModel> _messages = [];

  void _initWelcomeMessage() {
    _messages.add(
      ChatMessageModel(
        text: 'chatbot_welcome'.tr(),
        sender: MessageSender.bot,
        time: DateTime.now(),
      ),
    );
    emit(state.copyWith(messages: List.from(_messages)));
  }

  List<ChatMessageModel> get messages => List.unmodifiable(_messages);

  Future<void> sendMessage(String message) async {
    if (message.trim().isEmpty) return;

    _messages.add(
      ChatMessageModel(
        text: message,
        sender: MessageSender.user,
        time: DateTime.now(),
      ),
    );
    emit(
      state.copyWith(
        sendStatus: CubitState.loading,
        messages: List.from(_messages),
      ),
    );

    final response = await chatbotRepo.sendMessage(message);
    response.fold(
      (l) => emit(
        state.copyWith(
          sendStatus: CubitState.error,
          message: l,
          messages: List.from(_messages),
        ),
      ),
      (r) {
        _messages.add(
          ChatMessageModel(
            text: r,
            sender: MessageSender.bot,
            time: DateTime.now(),
          ),
        );
        emit(
          state.copyWith(
            sendStatus: CubitState.success,
            messages: List.from(_messages),
          ),
        );
      },
    );
  }
}
