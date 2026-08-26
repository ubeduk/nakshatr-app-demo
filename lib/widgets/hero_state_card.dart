import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';

/// Large centered icon + title + message card used for prominent mission
/// states (e.g. a big "Locked" card, or a "Mission Completed!" celebration).
class HeroStateCard extends StatelessWidget {
  const HeroStateCard({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.color = AppColors.secondary,
    this.background,
  });

  final IconData icon;
  final String title;
  final String message;
  final Color color;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
      decoration: BoxDecoration(
        color: background ?? color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Icon(icon, size: 30, color: AppColors.white),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: color),
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary, height: 1.5),
          ),
        ],
      ),
    );
  }
}
