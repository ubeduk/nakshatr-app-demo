import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/state/demo_state_controller.dart';
import '../../../app/theme/app_colors.dart';
import '../../../data/models/competency.dart';
import '../../../data/models/mission.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/avatar_stack.dart';
import '../../../widgets/drone_icon.dart';
import '../../../widgets/eyebrow_label.dart';
import '../../../widgets/fade_slide_in.dart';
import '../controllers/home_shell_controller.dart';
import '../controllers/student_home_controller.dart';

class StudentHomeView extends GetView<StudentHomeController> {
  const StudentHomeView({super.key});

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final demoState = Get.find<DemoStateController>();
    final shell = Get.find<HomeShellController>();
    final mission = controller.currentMission;
    final lastMission = controller.lastVerifiedMission;
    final team = controller.team;
    final student = controller.student;
    final topInset = MediaQuery.of(context).padding.top;

    final independentCount =
        DemoRepository.studentCompetencies.where((sc) => sc.level == CompetencyLevel.independent).length;
    final missionsInProgress = DemoRepository.missions.where((m) => m.status == MissionStatus.active).length;
    final nextDay = student.currentDay + 1;

    // How far the "Journey Progress" card is pulled up to overlap the hero
    // above it. Transform.translate is paint-only — it does NOT shrink the
    // space the Column reserves for this child, so the card's full natural
    // height (whatever it ends up being) is always accounted for and the
    // section below can never get overlapped or clipped. The trade-off is
    // a shiftAmount-sized gap after the card, which reads fine visually.
    // (A tempting alternative — negative Padding to "reclaim" that gap —
    // is invalid in Flutter: RenderPadding asserts non-negative padding
    // and throws immediately.)
    const heroCardShift = 44.0;

    return Column(
      children: [
        FadeSlideIn(
          index: 0,
          child: _HeroSection(
            topInset: topInset,
            initials: student.initials,
            greeting: '$_greeting, Aarav 👋',
            teamLabel: '${team.name} • ${DemoRepository.batchById(team.batchId).name}',
            onTour: shell.replayTutorial,
            onNotifications: () => Get.toNamed(AppRoutes.notifications),
          ),
        ),
        Transform.translate(
          offset: const Offset(0, -heroCardShift),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: FadeSlideIn(
              index: 1,
              child: _JourneyProgressCard(day: student.currentDay, totalDays: student.totalDays, nextDay: nextDay),
            ),
          ),
        ),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
            children: [
              FadeSlideIn(
                index: 2,
                child: _StatsCard(
                  missionsVerified: team.missionsVerified,
                  missionsInProgress: missionsInProgress,
                  evidenceCount: DemoRepository.evidence.length,
                  independentCount: independentCount,
                  memberCount: team.members.length,
                  teamName: team.name,
                ),
              ),
              const SizedBox(height: 22),
              FadeSlideIn(
                index: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const EyebrowLabel('CURRENT MISSION'),
                    const SizedBox(height: 10),
                    KeyedSubtree(
                      key: controller.currentMissionCardKey,
                      child: Obx(
                        () => _CurrentMissionCard(
                          day: mission.day,
                          title: mission.title,
                          summary: mission.summary,
                          isCompleted: demoState.effectiveStatus(mission) == MissionStatus.completed,
                          onTap: () => controller.openMission(mission.id),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              FadeSlideIn(
                index: 4,
                child: _TeamSnapshotCard(
                  onTap: () => controller.openTeam(team.id),
                  memberInitials: team.members.map((m) => m.initials).toList(),
                  missionsVerified: team.missionsVerified,
                  totalMissions: team.totalMissions,
                ),
              ),
              const SizedBox(height: 14),
              FadeSlideIn(
                index: 5,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _MiniCard(
                        icon: Icons.lock_open_rounded,
                        iconColor: AppColors.success,
                        background: AppColors.successBackground,
                        title: '1 Approach\nUnlocked',
                        subtitle: 'from Mission 11',
                        footer: 'View Now',
                        footerColor: AppColors.success,
                        onTap: () => controller.openMission(lastMission.id),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _MiniCard(
                        icon: Icons.verified_user_rounded,
                        iconColor: AppColors.secondary,
                        eyebrow: 'INSTRUCTOR UPDATE',
                        title: 'Mission 11 Verified',
                        titleIcon: Icons.verified_rounded,
                        subtitle: lastMission.title,
                        footer: 'View Details',
                        footerColor: AppColors.secondary,
                        onTap: () => controller.openMission(lastMission.id),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              FadeSlideIn(
                index: 6,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _MiniCard(
                        icon: Icons.campaign_rounded,
                        iconColor: AppColors.secondary,
                        eyebrow: 'LATEST UPDATE',
                        title: 'New DGCA Update',
                        subtitle: 'Operational guideline for drone flights in urban environments.',
                        footer: '2h ago',
                        footerColor: AppColors.textSecondary,
                        showFooterChevron: false,
                        onTap: () => Get.toNamed(AppRoutes.notifications),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Builder(
                        builder: (context) {
                          final opportunity = DemoRepository.opportunities.first;
                          final org = DemoRepository.organizationById(opportunity.orgId);
                          return _MiniCard(
                            icon: Icons.work_outline_rounded,
                            iconColor: AppColors.navy,
                            eyebrow: 'RECOMMENDED FOR YOU',
                            title: opportunity.title,
                            subtitle: org.name,
                            subtitleIcon: org.verified ? Icons.verified_rounded : null,
                            extraLines: [opportunity.location, opportunity.deadlineLabel],
                            footer: 'View Opportunity',
                            footerColor: AppColors.secondary,
                            onTap: () => controller.openOpportunity(opportunity.id),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              FadeSlideIn(index: 7, child: _ClassroomAiBanner(onTap: controller.openClassroomAi)),
            ],
          ),
        ),
      ],
    );
  }
}

/// Full-bleed dark hero (paints behind the status bar on purpose) carrying
/// identity and a decorative drone glyph. The "Journey Progress" card that
/// overlaps its bottom edge is composed by the parent, not by this widget —
/// see the Transform.translate + negative-padding trick in
/// [StudentHomeView.build], which keeps the overlap amount correct
/// regardless of how tall that card's content ends up being.
class _HeroSection extends StatelessWidget {
  const _HeroSection({
    required this.topInset,
    required this.initials,
    required this.greeting,
    required this.teamLabel,
    required this.onTour,
    required this.onNotifications,
  });

  final double topInset;
  final String initials;
  final String greeting;
  final String teamLabel;
  final VoidCallback onTour;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, topInset + 14, 20, 66),
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(32), bottomRight: Radius.circular(32)),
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
            right: -10,
            top: -6,
            child: Opacity(
              opacity: 0.16,
              child: DroneIcon(size: 116, color: AppColors.white),
            ),
          ),
          Positioned(
            right: 30,
            top: 44,
            child: _RadarRings(),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.white.withValues(alpha: 0.16),
                      border: Border.all(color: AppColors.white.withValues(alpha: 0.4), width: 1.4),
                    ),
                    child: Text(
                      initials,
                      style: const TextStyle(color: AppColors.white, fontWeight: FontWeight.w700, fontSize: 15.5),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      greeting,
                      style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700, color: AppColors.white, height: 1.2),
                    ),
                  ),
                  _HeroIconButton(icon: Icons.notifications_none_rounded, onTap: onNotifications, showBadge: true),
                  const SizedBox(width: 8),
                  _HeroIconButton(icon: Icons.help_outline_rounded, tooltip: 'Take a tour', onTap: onTour),
                ],
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.only(left: 58),
                child: Text(
                  teamLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12.5, color: AppColors.white.withValues(alpha: 0.78)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RadarRings extends StatelessWidget {
  const _RadarRings();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 90,
      height: 90,
      child: Stack(
        alignment: Alignment.center,
        children: [
          for (final size in [90.0, 62.0, 34.0])
            Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white.withValues(alpha: 0.14), width: 1),
              ),
            ),
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.white.withValues(alpha: 0.5)),
          ),
        ],
      ),
    );
  }
}

class _HeroIconButton extends StatelessWidget {
  const _HeroIconButton({required this.icon, required this.onTap, this.tooltip, this.showBadge = false});

  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;
  final bool showBadge;

  @override
  Widget build(BuildContext context) {
    final button = InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 38,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: AppColors.white.withValues(alpha: 0.14), shape: BoxShape.circle),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Icon(icon, color: AppColors.white, size: 19),
            if (showBadge)
              Positioned(
                right: -1,
                top: -1,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: AppColors.warning, shape: BoxShape.circle),
                ),
              ),
          ],
        ),
      ),
    );
    return tooltip != null ? Tooltip(message: tooltip!, child: button) : button;
  }
}

/// The white card that overlaps the bottom of the hero: today's progress
/// on the left, the next locked milestone on the right.
class _JourneyProgressCard extends StatelessWidget {
  const _JourneyProgressCard({required this.day, required this.totalDays, required this.nextDay});

  final int day;
  final int totalDays;
  final int nextDay;

  @override
  Widget build(BuildContext context) {
    final progress = day / totalDays;
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 16, 16, 16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppColors.navy.withValues(alpha: 0.12), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 6,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const EyebrowLabel('JOURNEY PROGRESS'),
                  const SizedBox(height: 6),
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                      children: [
                        const TextSpan(text: 'Day '),
                        TextSpan(text: '$day', style: const TextStyle(color: AppColors.secondary)),
                        TextSpan(text: ' of $totalDays'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: SizedBox(
                            height: 6,
                            child: TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: progress),
                              duration: const Duration(milliseconds: 900),
                              curve: Curves.easeOutCubic,
                              builder: (context, value, _) => LinearProgressIndicator(
                                value: value,
                                backgroundColor: AppColors.indicatorInactive,
                                valueColor: const AlwaysStoppedAnimation(AppColors.secondary),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${(progress * 100).round()}%',
                        style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.secondary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 14),
              child: VerticalDivider(color: AppColors.indicatorInactive, width: 1),
            ),
            Expanded(
              flex: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.event_available_rounded, size: 13, color: AppColors.textSecondary),
                      SizedBox(width: 4),
                      Expanded(child: EyebrowLabel('NEXT MILESTONE')),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Day $nextDay',
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Unlocks after today',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Single white card with four count-up stats separated by dividers.
class _StatsCard extends StatelessWidget {
  const _StatsCard({
    required this.missionsVerified,
    required this.missionsInProgress,
    required this.evidenceCount,
    required this.independentCount,
    required this.memberCount,
    required this.teamName,
  });

  final int missionsVerified;
  final int missionsInProgress;
  final int evidenceCount;
  final int independentCount;
  final int memberCount;
  final String teamName;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.indicatorInactive),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            Expanded(
              child: _StatItem(
                icon: Icons.check_circle_rounded,
                iconColor: AppColors.success,
                iconBackground: AppColors.successBackground,
                value: missionsVerified,
                label: 'Missions',
                sublabel: '$missionsInProgress in progress',
                sublabelColor: AppColors.success,
              ),
            ),
            const VerticalDivider(color: AppColors.indicatorInactive, width: 1),
            Expanded(
              child: _StatItem(
                icon: Icons.image_rounded,
                iconColor: AppColors.secondary,
                iconBackground: AppColors.lightBlue,
                value: evidenceCount,
                label: 'Evidence',
                sublabel: 'Verified',
                sublabelColor: AppColors.secondary,
              ),
            ),
            const VerticalDivider(color: AppColors.indicatorInactive, width: 1),
            Expanded(
              child: _StatItem(
                icon: Icons.star_rounded,
                iconColor: AppColors.navy,
                iconBackground: AppColors.lightBlueSecondary,
                value: independentCount,
                label: 'Competency',
                sublabel: 'Level up!',
                sublabelColor: AppColors.navy,
              ),
            ),
            const VerticalDivider(color: AppColors.indicatorInactive, width: 1),
            Expanded(
              child: _StatItem(
                icon: Icons.groups_rounded,
                iconColor: AppColors.warning,
                iconBackground: AppColors.warningBackground,
                value: memberCount,
                label: 'Team Members',
                sublabel: teamName,
                sublabelColor: AppColors.warning,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    required this.value,
    required this.label,
    required this.sublabel,
    required this.sublabelColor,
  });

  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final int value;
  final String label;
  final String sublabel;
  final Color sublabelColor;

  @override
  Widget build(BuildContext context) {
    return Column(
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
          style: const TextStyle(fontSize: 10, color: AppColors.textSecondary, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 2),
        Text(
          sublabel,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 9.5, color: sublabelColor, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}

/// Dark "Current Mission" hero card with a thumbnail, live status, and a
/// decorative radar graphic — the day's headline moment on Home.
class _CurrentMissionCard extends StatelessWidget {
  const _CurrentMissionCard({
    required this.day,
    required this.title,
    required this.summary,
    required this.isCompleted,
    required this.onTap,
  });

  final int day;
  final String title;
  final String summary;
  final bool isCompleted;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.navy, AppColors.secondary],
          ),
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(right: -8, top: 8, child: _RadarRings()),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      width: 68,
                      height: 68,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const DroneIcon(size: 34, color: AppColors.white),
                    ),
                    Positioned(
                      left: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.white.withValues(alpha: 0.9),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '$day',
                          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: AppColors.navy),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isCompleted)
                        Row(
                          children: const [
                            Icon(Icons.verified_rounded, size: 13, color: AppColors.white),
                            SizedBox(width: 5),
                            Text(
                              'VERIFIED',
                              style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.white, letterSpacing: 0.5),
                            ),
                          ],
                        )
                      else
                        const _LivePulseDot(),
                      const SizedBox(height: 5),
                      Text(
                        title,
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.white),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        summary,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 12, color: AppColors.white.withValues(alpha: 0.82), height: 1.4),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Icon(Icons.calendar_today_rounded, size: 12, color: AppColors.white.withValues(alpha: 0.7)),
                          const SizedBox(width: 5),
                          Text(
                            'Assigned Day $day',
                            style: TextStyle(fontSize: 11, color: AppColors.white.withValues(alpha: 0.7), fontWeight: FontWeight.w600),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: 30,
                    height: 30,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                    child: const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.secondary),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Small pulsing dot + "IN PROGRESS" label — bounded (not infinite) so it
/// still settles for widget tests, but pulses a few times on load to draw
/// the eye to what's active right now.
class _LivePulseDot extends StatelessWidget {
  const _LivePulseDot();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
        ).animate(onPlay: (c) => c.repeat(reverse: true, count: 5)).fadeIn(duration: 500.ms, curve: Curves.easeInOut),
        const SizedBox(width: 6),
        Text(
          'IN PROGRESS',
          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.white.withValues(alpha: 0.9), letterSpacing: 0.5),
        ),
      ],
    );
  }
}

/// Team card: avatar stack, a "View Team" pill, and a live mission
/// progress bar so the team's standing is visible without leaving Home.
class _TeamSnapshotCard extends StatelessWidget {
  const _TeamSnapshotCard({
    required this.onTap,
    required this.memberInitials,
    required this.missionsVerified,
    required this.totalMissions,
  });

  final VoidCallback onTap;
  final List<String> memberInitials;
  final int missionsVerified;
  final int totalMissions;

  @override
  Widget build(BuildContext context) {
    final progress = missionsVerified / totalMissions;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.indicatorInactive),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AvatarStack(initialsList: memberInitials, size: 34),
              const Spacer(),
              InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(color: AppColors.lightBlue, borderRadius: BorderRadius.circular(20)),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.groups_rounded, size: 15, color: AppColors.secondary),
                      SizedBox(width: 5),
                      Text('View Team', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.secondary)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.emoji_events_rounded, size: 15, color: AppColors.warning),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  '$missionsVerified / $totalMissions Missions Verified',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              height: 6,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: progress),
                duration: const Duration(milliseconds: 900),
                curve: Curves.easeOutCubic,
                builder: (context, value, _) => LinearProgressIndicator(
                  value: value,
                  backgroundColor: AppColors.indicatorInactive,
                  valueColor: const AlwaysStoppedAnimation(AppColors.secondary),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Compact half-width card used for the two 2-column grids on Home
/// (Approach Unlocked / Instructor Update, Latest Update / Recommended).
class _MiniCard extends StatelessWidget {
  const _MiniCard({
    required this.icon,
    required this.iconColor,
    this.eyebrow,
    required this.title,
    this.titleIcon,
    this.subtitle,
    this.subtitleIcon,
    this.extraLines = const [],
    required this.footer,
    required this.footerColor,
    this.showFooterChevron = true,
    this.background = AppColors.white,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String? eyebrow;
  final String title;
  final IconData? titleIcon;
  final String? subtitle;
  final IconData? subtitleIcon;
  final List<String> extraLines;
  final String footer;
  final Color footerColor;
  final bool showFooterChevron;
  final Color background;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.indicatorInactive),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: iconColor.withValues(alpha: 0.12), shape: BoxShape.circle),
              child: Icon(icon, size: 17, color: iconColor),
            ),
            const SizedBox(height: 10),
            if (eyebrow != null) ...[
              EyebrowLabel(eyebrow!),
              const SizedBox(height: 4),
            ],
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary, height: 1.25),
                  ),
                ),
                if (titleIcon != null) ...[
                  const SizedBox(width: 4),
                  Icon(titleIcon, size: 14, color: AppColors.success),
                ],
              ],
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 4),
              Row(
                children: [
                  Flexible(
                    child: Text(
                      subtitle!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
                    ),
                  ),
                  if (subtitleIcon != null) ...[
                    const SizedBox(width: 3),
                    Icon(subtitleIcon, size: 12, color: AppColors.success),
                  ],
                ],
              ),
            ],
            for (final line in extraLines) ...[
              const SizedBox(height: 3),
              Text(
                line,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
              ),
            ],
            const SizedBox(height: 10),
            Row(
              children: [
                Flexible(
                  child: Text(
                    footer,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: footerColor),
                  ),
                ),
                if (showFooterChevron) Icon(Icons.chevron_right_rounded, size: 15, color: footerColor),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ClassroomAiBanner extends StatelessWidget {
  const _ClassroomAiBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(colors: [AppColors.navy, AppColors.secondary]),
      ),
      child: Row(
        children: [
          Container(
                width: 42,
                height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.white.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(Icons.smart_toy_outlined, color: AppColors.white, size: 22),
              )
              // Bounded repeat — see the comment on _LivePulseDot above.
              .animate(onPlay: (c) => c.repeat(reverse: true, count: 5))
              .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 700.ms, curve: Curves.easeInOut),
          const SizedBox(width: 13),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Classroom AI Demo',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.white),
                ),
                SizedBox(height: 3),
                Text(
                  'See how AI guides your mission journey step-by-step — not answers.',
                  style: TextStyle(fontSize: 11, color: Colors.white70, height: 1.3),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(20)),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Try Demo', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.navy)),
                  SizedBox(width: 4),
                  Icon(Icons.arrow_forward_rounded, size: 15, color: AppColors.navy),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
