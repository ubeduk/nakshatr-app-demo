import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/state/demo_state_controller.dart';
import '../../../app/theme/app_colors.dart';
import '../../../data/models/journey_day.dart';
import '../../../data/models/mission.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/drone_icon.dart';
import '../../../widgets/fade_slide_in.dart';
import '../controllers/journey_controller.dart';

class JourneyView extends GetView<JourneyController> {
  const JourneyView({super.key});

  @override
  Widget build(BuildContext context) {
    final demoState = Get.find<DemoStateController>();
    final student = DemoRepository.aarav;
    final timeline = controller.timeline;
    final completedCount = timeline.where((e) => e.status == MissionStatus.completed).length;
    final activeCount = timeline.where((e) => e.status == MissionStatus.active).length;
    final lockedCount = timeline.where((e) => e.status == MissionStatus.locked).length;

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          FadeSlideIn(
            index: 0,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '30-Day Journey',
                        style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Every mission, verified or ahead.',
                        style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                _AppBarIconButton(icon: Icons.search_rounded, onTap: () {}),
                const SizedBox(width: 8),
                _AppBarIconButton(icon: Icons.tune_rounded, onTap: () {}),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FadeSlideIn(
            index: 1,
            child: _JourneyHero(
              day: student.currentDay,
              totalDays: student.totalDays,
              batchName: DemoRepository.batchNkt01.name,
            ),
          ),
          const SizedBox(height: 16),
          FadeSlideIn(
            index: 2,
            child: Row(
              children: [
                Expanded(
                  child: _JourneyStatCard(
                    icon: Icons.check_circle_rounded,
                    iconColor: AppColors.success,
                    iconBackground: AppColors.successBackground,
                    value: completedCount,
                    label: 'Completed',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _JourneyStatCard(
                    icon: Icons.autorenew_rounded,
                    iconColor: AppColors.secondary,
                    iconBackground: AppColors.lightBlue,
                    value: activeCount,
                    label: 'In Progress',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _JourneyStatCard(
                    icon: Icons.lock_rounded,
                    iconColor: AppColors.locked,
                    iconBackground: AppColors.lockedBackground,
                    value: lockedCount,
                    label: 'Locked',
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          FadeSlideIn(
            index: 3,
            child: Obx(
              () => _SegmentedTabs(
                selectedIndex: controller.selectedTab.value,
                labels: const ['Missions', 'Timeline'],
                onChanged: controller.selectTab,
              ),
            ),
          ),
          const SizedBox(height: 18),
          FadeSlideIn(
            index: 4,
            child: Obx(
              () => controller.selectedTab.value == 0
                  ? Column(
                      children: [
                        for (final entry in timeline) ...[
                          _DetailedMissionCard(
                            entry: entry,
                            status: entry.missionId == DemoRepository.mission12.id
                                ? demoState.effectiveStatus(DemoRepository.mission12)
                                : entry.status,
                            onTap: entry.missionId != null
                                ? () => controller.openMission(entry.missionId!)
                                : null,
                          ),
                          const SizedBox(height: 12),
                        ],
                      ],
                    )
                  : _WindingTimeline(
                      entries: timeline,
                      resolveStatus: (entry) => entry.missionId == DemoRepository.mission12.id
                          ? demoState.effectiveStatus(DemoRepository.mission12)
                          : entry.status,
                      onDayTap: (entry) => controller.openMission(entry.missionId!),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AppBarIconButton extends StatelessWidget {
  const _AppBarIconButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 38,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.indicatorInactive),
        ),
        child: Icon(icon, size: 18, color: AppColors.textPrimary),
      ),
    );
  }
}

/// Dark gradient hero: day progress and a decorative drone glyph — mirrors
/// the visual language of the redesigned Home tab so the two headline
/// screens read as one system.
class _JourneyHero extends StatelessWidget {
  const _JourneyHero({required this.day, required this.totalDays, required this.batchName});

  final int day;
  final int totalDays;
  final String batchName;

  @override
  Widget build(BuildContext context) {
    final progress = day / totalDays;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(26)),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.splashTop, AppColors.navy],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -14,
            top: -18,
            child: Opacity(
              opacity: 0.14,
              child: DroneIcon(size: 104, color: AppColors.white),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                batchName,
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.white.withValues(alpha: 0.75)),
              ),
              const SizedBox(height: 4),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: RichText(
                      overflow: TextOverflow.ellipsis,
                      text: TextSpan(
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.white),
                        children: [
                          const TextSpan(text: 'Day '),
                          TextSpan(text: '$day', style: const TextStyle(color: AppColors.lightBlueSecondary)),
                          TextSpan(text: ' of $totalDays'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      '${(progress * 100).round()}% complete',
                      textAlign: TextAlign.right,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11.5, color: AppColors.white.withValues(alpha: 0.85)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  height: 7,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: progress),
                    duration: const Duration(milliseconds: 900),
                    curve: Curves.easeOutCubic,
                    builder: (context, value, _) => LinearProgressIndicator(
                      value: value,
                      backgroundColor: AppColors.white.withValues(alpha: 0.18),
                      valueColor: const AlwaysStoppedAnimation(AppColors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _JourneyStatCard extends StatelessWidget {
  const _JourneyStatCard({
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final int value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.indicatorInactive),
      ),
      child: Column(
        children: [
          Container(
            width: 30,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: iconBackground, shape: BoxShape.circle),
            child: Icon(icon, size: 15, color: iconColor),
          ),
          const SizedBox(height: 8),
          TweenAnimationBuilder<int>(
            tween: IntTween(begin: 0, end: value),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOutCubic,
            builder: (context, v, _) => Text(
              '$v',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: AppColors.textPrimary),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 10.5, color: AppColors.textSecondary, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}

/// Two-way pill toggle with an animated sliding highlight — replaces the
/// old plain on/off tab buttons with a nicer, still-lightweight control.
class _SegmentedTabs extends StatelessWidget {
  const _SegmentedTabs({required this.selectedIndex, required this.labels, required this.onChanged});

  final int selectedIndex;
  final List<String> labels;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: AppColors.lockedBackground, borderRadius: BorderRadius.circular(14)),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final segmentWidth = (constraints.maxWidth - 8) / labels.length;
          return Stack(
            children: [
              AnimatedPositioned(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                left: segmentWidth * selectedIndex,
                width: segmentWidth,
                top: 0,
                bottom: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(11),
                    boxShadow: [BoxShadow(color: AppColors.navy.withValues(alpha: 0.08), blurRadius: 8, offset: const Offset(0, 2))],
                  ),
                ),
              ),
              Row(
                children: [
                  for (var i = 0; i < labels.length; i++)
                    Expanded(
                      child: InkWell(
                        onTap: () => onChanged(i),
                        borderRadius: BorderRadius.circular(11),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Text(
                            labels[i],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                              color: selectedIndex == i ? AppColors.secondary : AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Richer per-day card for the Missions list: day badge, week grouping,
/// status, and — for every day with real mission data — a summary plus
/// evidence and competency counts pulled straight from the repository.
class _DetailedMissionCard extends StatelessWidget {
  const _DetailedMissionCard({required this.entry, required this.status, required this.onTap});

  final JourneyDayEntry entry;
  final MissionStatus status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final locked = status == MissionStatus.locked;
    final mission = entry.missionId != null ? DemoRepository.missionById(entry.missionId!) : null;
    final week = ((entry.day - 1) ~/ 7) + 1;

    return InkWell(
      onTap: locked ? null : onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: status == MissionStatus.active ? AppColors.secondary.withValues(alpha: 0.4) : AppColors.indicatorInactive,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: locked ? AppColors.lockedBackground : AppColors.lightBlue,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${entry.day}',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15, color: locked ? AppColors.locked : AppColors.secondary),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'WEEK $week',
                        style: const TextStyle(fontSize: 9.5, fontWeight: FontWeight.w700, color: AppColors.textSecondary, letterSpacing: 0.5),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        locked ? 'Day ${entry.day}' : entry.title,
                        style: TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700, color: locked ? AppColors.locked : AppColors.textPrimary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                switch (status) {
                  MissionStatus.completed => const _StatusChip(label: 'Verified', color: AppColors.success, icon: Icons.verified_rounded),
                  MissionStatus.active => const _StatusChip(label: 'In Progress', color: AppColors.secondary, icon: Icons.autorenew_rounded),
                  MissionStatus.locked => const _StatusChip(label: 'Locked', color: AppColors.locked, icon: Icons.lock_rounded),
                },
              ],
            ),
            if (mission != null && !locked) ...[
              const SizedBox(height: 10),
              Text(
                mission.summary,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary, height: 1.4),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _MetaChip(icon: Icons.photo_library_outlined, label: '${DemoRepository.evidenceForMission(mission.id).length} evidence'),
                  if (mission.competencyIds.isNotEmpty)
                    _MetaChip(icon: Icons.workspace_premium_outlined, label: '${mission.competencyIds.length} competencies'),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.color, required this.icon});

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: color),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: color)),
        ],
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  const _MetaChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: AppColors.textSecondary),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

/// Vertical, alternating-side path — a deliberately different layout from
/// a plain scrolling list: a single connecting line threads down the
/// center, with each day's marker and mini-card branching left or right
/// as it winds down the page (think trail-map, not spreadsheet).
class _WindingTimeline extends StatelessWidget {
  const _WindingTimeline({required this.entries, required this.resolveStatus, required this.onDayTap});

  final List<JourneyDayEntry> entries;
  final MissionStatus Function(JourneyDayEntry entry) resolveStatus;
  final ValueChanged<JourneyDayEntry> onDayTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 20,
          bottom: 20,
          left: 0,
          right: 0,
          child: Center(
            child: Container(width: 2, color: AppColors.indicatorInactive),
          ),
        ),
        Column(
          children: [
            for (var i = 0; i < entries.length; i++)
              _WindingNode(
                entry: entries[i],
                status: resolveStatus(entries[i]),
                onLeft: i.isEven,
                onTap: entries[i].missionId != null ? () => onDayTap(entries[i]) : null,
              ),
          ],
        ),
      ],
    );
  }
}

class _WindingNode extends StatelessWidget {
  const _WindingNode({required this.entry, required this.status, required this.onLeft, required this.onTap});

  final JourneyDayEntry entry;
  final MissionStatus status;
  final bool onLeft;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final locked = status == MissionStatus.locked;
    final card = _WindingCard(entry: entry, status: status, onTap: locked ? null : onTap);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(child: onLeft ? card : const SizedBox.shrink()),
          const SizedBox(width: 10),
          _WindingMarker(status: status),
          const SizedBox(width: 10),
          Expanded(child: !onLeft ? card : const SizedBox.shrink()),
        ],
      ),
    );
  }
}

class _WindingMarker extends StatelessWidget {
  const _WindingMarker({required this.status});

  final MissionStatus status;

  @override
  Widget build(BuildContext context) {
    switch (status) {
      case MissionStatus.completed:
        return Container(
          width: 30,
          height: 30,
          alignment: Alignment.center,
          decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
          child: const Icon(Icons.check_rounded, size: 16, color: AppColors.white),
        );
      case MissionStatus.active:
        return Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.secondary,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: AppColors.secondary.withValues(alpha: 0.45), blurRadius: 10, spreadRadius: 1)],
          ),
          child: const Icon(Icons.autorenew_rounded, size: 15, color: AppColors.white),
        );
      case MissionStatus.locked:
        return Container(
          width: 26,
          height: 26,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.white,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.indicatorInactive, width: 1.5),
          ),
          child: const Icon(Icons.lock_rounded, size: 12, color: AppColors.locked),
        );
    }
  }
}

class _WindingCard extends StatelessWidget {
  const _WindingCard({required this.entry, required this.status, required this.onTap});

  final JourneyDayEntry entry;
  final MissionStatus status;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final locked = status == MissionStatus.locked;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(
          color: locked ? AppColors.lockedBackground.withValues(alpha: 0.5) : AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: status == MissionStatus.active ? AppColors.secondary.withValues(alpha: 0.4) : AppColors.indicatorInactive,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Day ${entry.day}',
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: locked ? AppColors.locked : AppColors.textSecondary),
            ),
            const SizedBox(height: 2),
            Text(
              locked ? 'Locked' : entry.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: locked ? AppColors.locked : AppColors.textPrimary),
            ),
          ],
        ),
      ),
    );
  }
}
