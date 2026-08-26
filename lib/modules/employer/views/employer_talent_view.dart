import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/avatar_stack.dart';
import '../../../widgets/competency_chip.dart';
import '../../../widgets/empty_state_card.dart';
import '../../../widgets/filter_chip_bar.dart';
import '../../../widgets/status_pill.dart';
import '../controllers/employer_talent_controller.dart';

class EmployerTalentView extends GetView<EmployerTalentController> {
  const EmployerTalentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        title: const Text('Discover Talent', style: TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.indicatorInactive),
              ),
              child: const Row(
                children: [
                  Icon(Icons.search_rounded, size: 18, color: AppColors.textSecondary),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Search by skill, mission, batch...',
                      style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Obx(
              () => FilterChipBar(
                options: EmployerTalentController.filterLabels,
                selectedIndex: controller.selectedFilter.value,
                onSelected: controller.selectFilter,
              ),
            ),
            const SizedBox(height: 20),
            Obx(
              () => controller.hasVisibleTalent
                  ? InkWell(
                      onTap: controller.openAarav,
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: AppColors.indicatorInactive),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                InitialsAvatar(initials: DemoRepository.aarav.initials, size: 44),
                                const SizedBox(width: 12),
                                const Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('Aarav P.', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                                      Text(
                                        'Bhavnagar Pilot Batch 01 · Current Learner',
                                        style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                                      ),
                                    ],
                                  ),
                                ),
                                const StatusPill(
                                  label: 'Visible',
                                  foreground: AppColors.success,
                                  background: AppColors.successBackground,
                                  icon: Icons.visibility_rounded,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            CompetencyChipRow(
                              entries: DemoRepository.studentCompetencies
                                  .take(2)
                                  .map((sc) => MapEntry(DemoRepository.competencyById(sc.competencyId).name, sc.level))
                                  .toList(growable: false),
                            ),
                          ],
                        ),
                      ),
                    )
                  : const EmptyStateCard(
                      icon: Icons.person_search_rounded,
                      title: 'No matching talent',
                      message: 'Learners appear here once they consent to employer discovery.',
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
