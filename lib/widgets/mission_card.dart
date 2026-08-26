import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../data/models/mission.dart';
import 'locked_badge.dart';
import 'verified_badge.dart';

class MissionCard extends StatelessWidget {
  const MissionCard({
    super.key,
    required this.day,
    required this.title,
    required this.status,
    this.subtitle,
    this.onTap,
  });

  final int day;
  final String title;
  final MissionStatus status;
  final String? subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bool locked = status == MissionStatus.locked;
    return InkWell(
      onTap: locked ? null : onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: status == MissionStatus.active
                ? AppColors.secondary.withValues(alpha: 0.4)
                : AppColors.indicatorInactive,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: locked ? AppColors.lockedBackground : AppColors.lightBlue,
                shape: BoxShape.circle,
              ),
              child: Text(
                '$day',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: locked ? AppColors.locked : AppColors.secondary,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    locked ? 'Day $day' : title,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: locked ? AppColors.locked : AppColors.textPrimary,
                    ),
                  ),
                  if (subtitle != null && !locked) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 8),
            switch (status) {
              MissionStatus.completed => const VerifiedBadge(),
              MissionStatus.active => const ActivePill(),
              MissionStatus.locked => const LockedBadge(),
            },
          ],
        ),
      ),
    );
  }
}
