enum MessageSender { user, bot }

class ChatMessageModel {
  final String text;
  final MessageSender sender;
  final DateTime time;

  ChatMessageModel({
    required this.text,
    required this.sender,
    required this.time,
  });
}
