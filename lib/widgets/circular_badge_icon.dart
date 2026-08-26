import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';

/// Large circular icon badge used as a title-adjacent visual (e.g.
/// Competency Detail's shield icon).
class CircularBadgeIcon extends StatelessWidget {
  const CircularBadgeIcon({
    super.key,
    required this.icon,
    this.size = 64,
    this.color = AppColors.secondary,
    this.background,
  });

  final IconData icon;
  final double size;
  final Color color;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background ?? color.withValues(alpha: 0.12),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: size * 0.46, color: color),
    );
  }
}
