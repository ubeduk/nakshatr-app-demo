import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/state/demo_state_controller.dart';
import '../../../app/theme/app_colors.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/avatar_stack.dart';
import '../../../widgets/competency_chip.dart';
import '../../../widgets/evidence_thumbnail.dart';
import '../../../widgets/fade_slide_in.dart';
import '../../../widgets/menu_list_tile.dart';
import '../../../widgets/mission_card.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/stat_number_label.dart';
import '../../../widgets/tag_chip.dart';
import '../controllers/student_profile_controller.dart';

class StudentProfileView extends GetView<StudentProfileController> {
  const StudentProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final demoState = Get.find<DemoStateController>();
    final student = controller.student;
    final competencyEntries = DemoRepository.studentCompetencies
        .map((sc) => MapEntry(DemoRepository.competencyById(sc.competencyId).name, sc.level))
        .toList(growable: false);

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          FadeSlideIn(
            index: 0,
            child: Column(
              children: [
                InitialsAvatar(initials: student.initials, size: 84, background: AppColors.secondary),
                const SizedBox(height: 12),
                Text(
                  student.name,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                ),
                Text(
                  student.username,
                  style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          FadeSlideIn(
            index: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'About'),
                const SizedBox(height: 8),
                Text(
                  student.about,
                  style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          FadeSlideIn(
            index: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Focus Areas'),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final area in student.focusAreas) TagChip(label: area)],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          FadeSlideIn(
            index: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Batch & Team'),
                const SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.indicatorInactive),
                  ),
                  child: Column(
                    children: [
                      _InfoRow(
                        icon: Icons.school_outlined,
                        title: controller.batch.name,
                        subtitle: controller.batch.location,
                        onTap: controller.openBatch,
                      ),
                      const Divider(height: 1, color: AppColors.indicatorInactive),
                      _InfoRow(
                        icon: Icons.groups_outlined,
                        title: controller.team.name,
                        subtitle: '${controller.team.members.length} members',
                        onTap: controller.openTeam,
                      ),
                      const Divider(height: 1, color: AppColors.indicatorInactive),
                      _InfoRow(
                        icon: Icons.calendar_today_outlined,
                        title: 'Day ${student.currentDay} of ${student.totalDays}',
                        subtitle: '${((student.currentDay / student.totalDays) * 100).round()}% through the journey',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          FadeSlideIn(
            index: 4,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.indicatorInactive),
              ),
              child: StatNumberRow(
                stats: [
                  StatNumberLabel(value: '${controller.team.missionsVerified}', label: 'Missions Completed'),
                  StatNumberLabel(value: '${controller.verifiedEvidenceCount}', label: 'Evidence Items', color: AppColors.success),
                  StatNumberLabel(value: '${controller.independentCompetencyCount}', label: 'Independent', color: AppColors.secondary),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          FadeSlideIn(
            index: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(title: 'Competency Highlights', action: 'View Passport', onActionTap: controller.openPassport),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.indicatorInactive),
                  ),
                  child: CompetencyChipRow(entries: competencyEntries),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          FadeSlideIn(
            index: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SectionHeader(title: 'Evidence Gallery (${controller.allEvidence.length})'),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 14,
                  runSpacing: 14,
                  children: [for (final e in controller.allEvidence) EvidenceThumbnail(evidence: e)],
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          FadeSlideIn(
            index: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Mission History'),
                const SizedBox(height: 10),
                Obx(
                  () => Column(
                    children: [
                      for (final entry in controller.missionHistory) ...[
                        MissionCard(
                          day: entry.day,
                          title: entry.title,
                          status: entry.missionId == DemoRepository.mission12.id
                              ? demoState.effectiveStatus(DemoRepository.mission12)
                              : entry.status,
                          onTap: entry.missionId != null ? () => controller.openMission(entry.missionId!) : null,
                        ),
                        const SizedBox(height: 10),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          FadeSlideIn(
            index: 8,
            child: PrimaryButton(
              label: 'View Competency Passport',
              icon: Icons.badge_outlined,
              onPressed: controller.openPassport,
            ),
          ),
          const SizedBox(height: 12),
          FadeSlideIn(
            index: 9,
            child: Obx(
              () => MenuListTile(
                icon: demoState.recruiterVisibility.value ? Icons.visibility_rounded : Icons.visibility_off_rounded,
                iconColor: demoState.recruiterVisibility.value ? AppColors.success : AppColors.locked,
                title: 'Recruiter Visibility',
                subtitle: demoState.recruiterVisibility.value
                    ? 'Visible to verified employers'
                    : 'Hidden from employers',
                onTap: controller.openRecruiterVisibility,
              ),
            ),
          ),
          const SizedBox(height: 20),
          FadeSlideIn(
            index: 10,
            child: Center(
              child: TextButton.icon(
                onPressed: () => Get.offAllNamed(AppRoutes.personaSelector),
                icon: const Icon(Icons.swap_horiz_rounded, size: 18, color: AppColors.textSecondary),
                label: const Text(
                  'Switch Persona',
                  style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.title, required this.subtitle, this.onTap});

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Icon(icon, size: 19, color: AppColors.secondary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary)),
                  Text(subtitle, style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary)),
                ],
              ),
            ),
            if (onTap != null) const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
