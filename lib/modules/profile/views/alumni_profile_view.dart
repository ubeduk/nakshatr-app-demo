import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/avatar_stack.dart';
import '../../../widgets/fade_slide_in.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/verified_badge.dart';
import '../controllers/alumni_profile_controller.dart';

class AlumniProfileView extends GetView<AlumniProfileController> {
  const AlumniProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          FadeSlideIn(
            index: 0,
            child: Column(
              children: [
                InitialsAvatar(initials: controller.alumnus.initials, size: 84, background: AppColors.navy),
                const SizedBox(height: 12),
                Text(
                  controller.alumnus.name,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                ),
                Text(
                  controller.alumnus.headline,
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
                  controller.alumnus.about,
                  style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          FadeSlideIn(
            index: 2,
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.successBackground,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  Icon(Icons.workspace_premium_rounded, color: AppColors.success),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Nakshatr Verified Course Record',
                      style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                    ),
                  ),
                  VerifiedBadge(),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          FadeSlideIn(
            index: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Alumni Work'),
                const SizedBox(height: 10),
                for (final work in DemoRepository.alumniWork) ...[
                  InkWell(
                    onTap: () => controller.openWork(work.id),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.indicatorInactive),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              work.title,
                              style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),
          FadeSlideIn(
            index: 4,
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
