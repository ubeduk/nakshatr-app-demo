import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';

/// A checkmark + text row used for goal/strength/highlight lists (e.g.
/// "Your Goals", "Team Strengths", "Highlights").
class ChecklistRow extends StatelessWidget {
  const ChecklistRow({super.key, required this.text, this.checked = true});

  final String text;
  final bool checked;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            checked ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
            size: 17,
            color: checked ? AppColors.success : AppColors.textSecondary,
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
