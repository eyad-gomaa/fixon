import 'package:fixon/core/manager/assets_manager/icon_manager.dart';
import 'package:fixon/core/manager/color_manager/color_manager.dart';
import 'package:fixon/core/widgets/image/custom_image.dart';
import 'package:flutter/material.dart';

class ChatBotAvatar extends StatelessWidget {
  const ChatBotAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: ColorManager.primary.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: CustomImage(
          image: IconManager.chatBot,
          width: 20,
          height: 20,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
