import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';

/// Small uppercase section label (e.g. "CURRENT MISSION", "TEAM VEGA").
class EyebrowLabel extends StatelessWidget {
  const EyebrowLabel(this.text, {super.key, this.action, this.onActionTap});

  final String text;
  final String? action;
  final VoidCallback? onActionTap;

  @override
  Widget build(BuildContext context) {
    final label = Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.6,
        color: AppColors.textSecondary,
      ),
    );

    if (action == null) return label;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        label,
        GestureDetector(
          onTap: onActionTap,
          child: Text(
            action!,
            style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.secondary),
          ),
        ),
      ],
    );
  }
}
