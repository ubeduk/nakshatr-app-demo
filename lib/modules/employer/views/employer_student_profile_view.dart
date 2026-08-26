import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/avatar_stack.dart';
import '../../../widgets/competency_chip.dart';
import '../../../widgets/evidence_thumbnail.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/status_pill.dart';
import '../controllers/employer_student_profile_controller.dart';

class EmployerStudentProfileView extends GetView<EmployerStudentProfileController> {
  const EmployerStudentProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final competencyEntries = DemoRepository.studentCompetencies
        .map((sc) => MapEntry(DemoRepository.competencyById(sc.competencyId).name, sc.level))
        .toList(growable: false);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        title: const Text('Employer View', style: TextStyle(color: AppColors.textPrimary)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            Center(
              child: Column(
                children: [
                  InitialsAvatar(initials: controller.student.initials, size: 80, background: AppColors.secondary),
                  const SizedBox(height: 12),
                  const Text(
                    'Aarav P.',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Bhavnagar Pilot Batch 01',
                    style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 10),
                  Obx(
                    () => StatusPill(
                      label: controller.demoState.recruiterVisibility.value
                          ? 'Recruiter Visibility ON'
                          : 'Recruiter Visibility OFF',
                      foreground: controller.demoState.recruiterVisibility.value ? AppColors.success : AppColors.locked,
                      background: controller.demoState.recruiterVisibility.value
                          ? AppColors.successBackground
                          : AppColors.lockedBackground,
                      icon: Icons.visibility_rounded,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'About'),
            const SizedBox(height: 8),
            const Text(
              'Focused on building reliable and efficient drone systems.',
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5),
            ),
            const SizedBox(height: 20),
            const SectionHeader(title: 'Top Competencies'),
            const SizedBox(height: 10),
            CompetencyChipRow(entries: competencyEntries),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Selected verified evidence'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [for (final e in DemoRepository.evidence.take(3)) EvidenceThumbnail(evidence: e)],
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.lightBlue,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(Icons.shield_outlined, size: 16, color: AppColors.secondary),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Contact details are hidden. This is a safe, employer-facing projection of a '
                      'verified Nakshatr learner profile.',
                      style: TextStyle(fontSize: 11.5, color: AppColors.textPrimary, height: 1.4),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),
            Row(
              children: [
                Expanded(
                  child: Obx(
                    () => PrimaryButton(
                      label: controller.inviteSent.value ? 'Invite Sent' : 'Invite to Apply',
                      icon: controller.inviteSent.value ? Icons.check_circle_rounded : Icons.mail_outline_rounded,
                      onPressed: controller.inviteSent.value ? null : controller.inviteToApply,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Obx(
                    () => PrimaryButton(
                      label: controller.profileSaved.value ? 'Saved' : 'Save Profile',
                      icon: controller.profileSaved.value ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                      outlined: true,
                      onPressed: controller.profileSaved.value ? null : controller.saveProfile,
                    ),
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
