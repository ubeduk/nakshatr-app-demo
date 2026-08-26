import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/app_top_bar.dart';
import '../../../widgets/avatar_stack.dart';
import '../../../widgets/photo_banner.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/stat_number_label.dart';
import '../../../widgets/verified_badge.dart';
import '../controllers/previous_batch_controller.dart';

class PreviousBatchView extends GetView<PreviousBatchController> {
  const PreviousBatchView({super.key});

  @override
  Widget build(BuildContext context) {
    final batch = controller.previousBatch;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(title: 'Previous Batch', showTrailing: false),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const PhotoBanner(icon: Icons.groups_rounded, height: 150),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(
                    batch.name,
                    style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                  ),
                ),
                const VerifiedBadge(label: 'Completed'),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              batch.courseDates,
              style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Top Performing Teams'),
            const SizedBox(height: 10),
            for (final name in PreviousBatchController.topTeamNames) ...[
              Container(
                padding: const EdgeInsets.all(14),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.indicatorInactive),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.groups_rounded, color: AppColors.secondary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(name, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                    ),
                    const Text('View', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.secondary)),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 12),
            const SectionHeader(title: 'Batch Statistics'),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.indicatorInactive),
              ),
              child: StatNumberRow(
                stats: [
                  StatNumberLabel(value: '${batch.learnerCount}', label: 'Learners'),
                  const StatNumberLabel(value: '30', label: 'Missions'),
                  const StatNumberLabel(value: '100%', label: 'Completed', color: AppColors.success),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Standout Project'),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.lightBlue,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                batch.standoutNote ?? '',
                style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary, height: 1.5),
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Alumni Continuing The Work'),
            const SizedBox(height: 10),
            for (final work in DemoRepository.alumniWork) ...[
              InkWell(
                onTap: () => controller.openAlumniWork(work.id),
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
                      InitialsAvatar(initials: DemoRepository.mira.initials, size: 40),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DemoRepository.mira.name,
                              style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700),
                            ),
                            Text(
                              work.title,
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
            ],
            const SizedBox(height: 8),
            const Text(
              'Historical batch content is read-only in this demo.',
              style: TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}
