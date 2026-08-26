import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/app_top_bar.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/stat_number_label.dart';
import '../../../widgets/tag_chip.dart';
import '../../../widgets/verified_badge.dart';
import '../controllers/batch_controller.dart';

class BatchView extends GetView<BatchController> {
  const BatchView({super.key});

  @override
  Widget build(BuildContext context) {
    final batch = controller.batch;
    final teams = controller.teams;
    final avgCompleted = teams.isEmpty
        ? 0
        : teams.map((t) => t.missionsVerified).reduce((a, b) => a + b) / teams.length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppTopBar(title: batch.name, showTrailing: false),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    '${batch.learnerCount} Learners · ${batch.teamCount} Teams',
                    style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, fontWeight: FontWeight.w600),
                  ),
                ),
                if (batch.graduated) const VerifiedBadge(label: 'Completed'),
              ],
            ),
            const SizedBox(height: 18),
            const SectionHeader(title: 'Progress Overview'),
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
                  StatNumberLabel(
                    value: avgCompleted.toStringAsFixed(1),
                    label: 'Missions Completed',
                    color: AppColors.secondary,
                  ),
                  StatNumberLabel(
                    value: '${DemoRepository.aarav.currentDay}/${DemoRepository.aarav.totalDays}',
                    label: 'Current Day',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Teams'),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.indicatorInactive),
              ),
              child: Column(
                children: [
                  for (var i = 0; i < teams.length; i++) ...[
                    if (i > 0) const Divider(height: 1, color: AppColors.indicatorInactive),
                    InkWell(
                      onTap: () => controller.openTeam(teams[i].id),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                teams[i].name,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: i == 0 ? FontWeight.w700 : FontWeight.w600,
                                  color: i == 0 ? AppColors.secondary : AppColors.textPrimary,
                                ),
                              ),
                            ),
                            Text(
                              '${teams[i].missionsVerified} / ${teams[i].totalMissions}',
                              style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                            ),
                            const SizedBox(width: 6),
                            const Icon(Icons.chevron_right_rounded, size: 18, color: AppColors.textSecondary),
                          ],
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 22),
            const SectionHeader(title: 'Popular Topics'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final topic in DemoRepository.popularTopics) TagChip(label: '${topic.$1}  ${topic.$2}'),
              ],
            ),
            if (!batch.graduated) ...[
              const SizedBox(height: 24),
              PrimaryButton(
                label: 'Previous Batches',
                icon: Icons.history_rounded,
                outlined: true,
                onPressed: controller.openPreviousBatches,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
