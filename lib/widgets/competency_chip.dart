import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../data/models/competency.dart';

class CompetencyChip extends StatelessWidget {
  const CompetencyChip({super.key, required this.name, required this.level});

  final String name;
  final CompetencyLevel level;

  Color get _levelColor {
    switch (level) {
      case CompetencyLevel.independent:
        return AppColors.success;
      case CompetencyLevel.competent:
        return AppColors.secondary;
      case CompetencyLevel.assisted:
        return AppColors.locked;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _levelColor;
    return ConstrainedBox(
      // Competency names ("Evidence-Based Troubleshooting", …) can be long
      // enough that an unconstrained Row here overflows on narrow phones —
      // capping the chip's width and letting the name ellipsize (the level
      // label stays short and fixed) keeps it safe at any screen size.
      constraints: const BoxConstraints(maxWidth: 220),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.25)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              level.label,
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class CompetencyChipRow extends StatelessWidget {
  const CompetencyChipRow({super.key, required this.entries});

  final List<MapEntry<String, CompetencyLevel>> entries;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: entries
          .map((e) => CompetencyChip(name: e.key, level: e.value))
          .toList(growable: false),
    );
  }
}
