import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';

/// A big number over a small label, used in horizontal stat rows (e.g.
/// "11.4 Missions Completed", "12/30 Current Day").
class StatNumberLabel extends StatelessWidget {
  const StatNumberLabel({
    super.key,
    required this.value,
    required this.label,
    this.color = AppColors.textPrimary,
  });

  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: color),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

class StatNumberRow extends StatelessWidget {
  const StatNumberRow({super.key, required this.stats});

  final List<StatNumberLabel> stats;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < stats.length; i++) ...[
          if (i > 0) const SizedBox(width: 16),
          // Expanded (not the stats' own natural width) so long labels
          // ellipsize and the row distributes evenly instead of
          // overflowing on narrow phones.
          Expanded(child: stats[i]),
        ],
      ],
    );
  }
}
