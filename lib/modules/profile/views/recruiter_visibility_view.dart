import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../widgets/app_top_bar.dart';
import '../../../widgets/checklist_row.dart';
import '../../../widgets/circular_badge_icon.dart';
import '../controllers/recruiter_visibility_controller.dart';

class RecruiterVisibilityView extends GetView<RecruiterVisibilityController> {
  const RecruiterVisibilityView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(title: 'Recruiter Visibility', showTrailing: false),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const Text(
              'Control how employers can discover your profile.',
              style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 18),
            Obx(
              () => Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.indicatorInactive),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Visible to Recruiters',
                            style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            controller.demoState.recruiterVisibility.value
                                ? 'Open to Internships & Jobs'
                                : 'Currently hidden from employer discovery',
                            style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: controller.demoState.recruiterVisibility.value,
                      activeTrackColor: AppColors.secondary,
                      onChanged: controller.toggle,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'What recruiters can see',
              style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.indicatorInactive),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ChecklistRow(text: 'Name & Profile Photo'),
                  ChecklistRow(text: 'Course & Batch'),
                  ChecklistRow(text: 'Verified Skills & Passport'),
                  ChecklistRow(text: 'Projects & Evidence'),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Center(
              child: CircularBadgeIcon(
                icon: Icons.privacy_tip_outlined,
                size: 72,
                color: AppColors.secondary,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'You can change this anytime',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 6),
            const Text(
              'Nakshatr does not sell raw student data. Email and phone number are never shared.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 11.5, color: AppColors.textSecondary, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
