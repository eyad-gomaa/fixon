part of 'chatbot_cubit.dart';

class ChatbotState {
  final CubitState sendStatus;
  final List<ChatMessageModel> messages;
  final String? message;

  ChatbotState({
    this.sendStatus = CubitState.initial,
    this.messages = const [],
    this.message,
  });

  ChatbotState copyWith({
    CubitState? sendStatus,
    List<ChatMessageModel>? messages,
    String? message,
  }) {
    return ChatbotState(
      sendStatus: sendStatus ?? this.sendStatus,
      messages: messages ?? this.messages,
      message: message ?? this.message,
    );
  }
}
