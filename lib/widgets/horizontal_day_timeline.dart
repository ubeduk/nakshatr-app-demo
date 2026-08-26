import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../data/models/journey_day.dart';
import '../data/models/mission.dart';

/// Horizontal scrollable day-by-day progress path — a connecting line
/// threading through circular day markers (completed = green check,
/// active = filled blue, locked = muted outline).
class HorizontalDayTimeline extends StatelessWidget {
  const HorizontalDayTimeline({
    super.key,
    required this.entries,
    this.onDayTap,
    this.itemWidth = 54,
  });

  final List<JourneyDayEntry> entries;
  final ValueChanged<JourneyDayEntry>? onDayTap;
  final double itemWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 74,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: entries.length,
        itemBuilder: (context, index) {
          final entry = entries[index];
          final tappable = entry.missionId != null && onDayTap != null;
          return SizedBox(
            width: itemWidth,
            child: GestureDetector(
              onTap: tappable ? () => onDayTap!(entry) : null,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(
                    top: 17,
                    left: index == 0 ? itemWidth / 2 : 0,
                    right: index == entries.length - 1 ? itemWidth / 2 : 0,
                    child: Container(height: 2, color: AppColors.indicatorInactive),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      _DayMarker(status: entry.status),
                      const SizedBox(height: 6),
                      Text(
                        'Day ${entry.day}',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: entry.status == MissionStatus.active ? FontWeight.w700 : FontWeight.w500,
                          color: entry.status == MissionStatus.locked
                              ? AppColors.textSecondary
                              : AppColors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _DayMarker extends StatelessWidget {
  const _DayMarker({required this.status});

  final MissionStatus status;

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case MissionStatus.completed:
        return Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
          child: const Icon(Icons.check_rounded, size: 18, color: AppColors.white),
        );
      case MissionStatus.active:
        return Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.secondary,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: AppColors.secondary.withValues(alpha: 0.4), blurRadius: 10, spreadRadius: 1),
            ],
          ),
          child: const Icon(Icons.autorenew_rounded, size: 16, color: AppColors.white),
        );
      case MissionStatus.locked:
        return Container(
          width: 34,
          height: 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.indicatorInactive, width: 1.5),
          ),
          child: const Icon(Icons.lock_rounded, size: 14, color: AppColors.locked),
        );
    }
  }
}
