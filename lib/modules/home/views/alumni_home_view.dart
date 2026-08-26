import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/state/demo_state_controller.dart';
import '../../../app/theme/app_colors.dart';
import '../../../data/models/alumni_work.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/eyebrow_label.dart';
import '../../../widgets/fade_slide_in.dart';
import '../../../widgets/opportunity_card.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/verified_badge.dart';
import '../controllers/alumni_home_controller.dart';
import '../controllers/home_shell_controller.dart';

class AlumniHomeView extends GetView<AlumniHomeController> {
  const AlumniHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final demoState = Get.find<DemoStateController>();

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          FadeSlideIn(
            index: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back, ${controller.alumnus.name} 👋',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        controller.alumnus.alumniSince,
                        style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Get.find<HomeShellController>().replayTutorial(),
                  icon: const Icon(Icons.help_outline_rounded, color: AppColors.textPrimary),
                  tooltip: 'Take a tour',
                ),
                IconButton(
                  onPressed: () => Get.toNamed(AppRoutes.notifications),
                  icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary),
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
                const EyebrowLabel('YOUR JOURNEY'),
                const SizedBox(height: 10),
                Container(
                  key: controller.yourJourneyCardKey,
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [AppColors.secondary, AppColors.navy]),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              controller.batch.name,
                              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.white),
                            ),
                          ),
                          const VerifiedBadge(label: 'Completed'),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        controller.batch.courseDates,
                        style: TextStyle(fontSize: 11.5, color: AppColors.white.withValues(alpha: 0.75)),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: controller.viewCertificate,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.white,
                            side: const BorderSide(color: Colors.white54),
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          icon: const Icon(Icons.workspace_premium_outlined, size: 18),
                          label: const Text('View Certificate', style: TextStyle(fontWeight: FontWeight.w600)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          FadeSlideIn(
            index: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                EyebrowLabel(
                  'ALUMNI WORK',
                  action: 'Add Work',
                  onActionTap: controller.addWork,
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.indicatorInactive),
                  ),
                  child: Obx(
                    () => Row(
                      children: [
                        Icon(Icons.folder_outlined, color: AppColors.secondary),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            '${controller.publishedCount} Published'
                            '${demoState.alumniSubmissionState.value == AlumniSubmissionState.pendingReview ? ' · 1 Pending' : ''}',
                            style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          FadeSlideIn(
            index: 3,
            child: Column(
              children: [
                for (final work in controller.recentWork) ...[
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
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  work.title,
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  '${work.role} · ${work.dateLabel}',
                                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          FadeSlideIn(
            index: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const EyebrowLabel('OPPORTUNITIES'),
                const SizedBox(height: 10),
                Builder(
                  builder: (context) {
                    final opportunity = DemoRepository.opportunities.first;
                    final org = DemoRepository.organizationById(opportunity.orgId);
                    return Obx(
                      () => OpportunityCard(
                        title: opportunity.title,
                        orgName: org.name,
                        type: opportunity.type,
                        location: opportunity.location,
                        deadlineLabel: opportunity.deadlineLabel,
                        orgVerified: org.verified,
                        interestState: demoState.interestFor(opportunity.id),
                        onTap: () => controller.openOpportunity(opportunity.id),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          FadeSlideIn(
            index: 5,
            child: PrimaryButton(
              label: 'Add Alumni Work',
              icon: Icons.add_rounded,
              outlined: true,
              onPressed: controller.addWork,
            ),
          ),
        ],
      ),
    );
  }
}
