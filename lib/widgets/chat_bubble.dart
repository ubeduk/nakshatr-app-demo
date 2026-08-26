import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';

/// A single chat-style message bubble for the Classroom AI demo — AI
/// messages are left-aligned with a robot avatar on a blue bubble, user/team
/// messages are right-aligned on a white bubble.
class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, required this.text, required this.fromAi});

  final String text;
  final bool fromAi;

  @override
  Widget build(BuildContext context) {
    final bubble = Container(
      constraints: const BoxConstraints(maxWidth: 260),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: fromAi ? AppColors.lightBlue : AppColors.white,
        borderRadius: BorderRadius.only(
          topLeft: const Radius.circular(16),
          topRight: const Radius.circular(16),
          bottomLeft: Radius.circular(fromAi ? 4 : 16),
          bottomRight: Radius.circular(fromAi ? 16 : 4),
        ),
        border: fromAi ? null : Border.all(color: AppColors.indicatorInactive),
      ),
      child: Text(
        text,
        style: const TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.45),
      ),
    );

    final avatar = Container(
      width: 30,
      height: 30,
      alignment: Alignment.center,
      decoration: const BoxDecoration(color: AppColors.secondary, shape: BoxShape.circle),
      child: const Icon(Icons.smart_toy_outlined, size: 16, color: AppColors.white),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: fromAi ? MainAxisAlignment.start : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: fromAi
            ? [avatar, const SizedBox(width: 8), Flexible(child: bubble)]
            : [Flexible(child: bubble)],
      ),
    );
  }
}
