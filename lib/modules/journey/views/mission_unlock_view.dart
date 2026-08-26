import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/avatar_stack.dart';
import '../../../widgets/evidence_thumbnail.dart';
import '../../../widgets/hero_state_card.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/verified_badge.dart';
import '../controllers/mission_detail_controller.dart';

class MissionUnlockView extends GetView<MissionDetailController> {
  const MissionUnlockView({super.key});

  @override
  Widget build(BuildContext context) {
    final evidenceList = DemoRepository.evidenceForMission(controller.mission.id);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          children: [
            HeroStateCard(
              icon: Icons.check_rounded,
              title: 'Mission Completed!',
              message: 'Great work, Team Vega\nYou have unlocked other team approaches.',
              color: AppColors.success,
              background: AppColors.successBackground,
            ),
            if (evidenceList.isNotEmpty) ...[
              const SizedBox(height: 26),
              const SectionHeader(title: 'Your Evidence'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [for (final e in evidenceList) EvidenceThumbnail(evidence: e)],
              ),
            ],
            const SizedBox(height: 22),
            const SectionHeader(title: 'Instructor Verification'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.indicatorInactive),
              ),
              child: Row(
                children: [
                  const InitialsAvatar(initials: 'RM', size: 36),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DemoRepository.instructorName,
                          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                        ),
                        const Text(
                          'Just now',
                          style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  const VerifiedBadge(),
                ],
              ),
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              label: 'View Approaches',
              icon: Icons.compare_arrows_rounded,
              onPressed: controller.openApproaches,
            ),
          ],
        ),
      ),
    );
  }
}
