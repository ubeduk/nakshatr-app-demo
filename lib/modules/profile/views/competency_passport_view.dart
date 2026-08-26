import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/models/competency.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/app_top_bar.dart';
import '../../../widgets/circular_progress_ring.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/stat_number_label.dart';
import '../controllers/competency_passport_controller.dart';

class CompetencyPassportView extends GetView<CompetencyPassportController> {
  const CompetencyPassportView({super.key});

  Color _levelColor(CompetencyLevel level) {
    switch (level) {
      case CompetencyLevel.independent:
        return AppColors.success;
      case CompetencyLevel.competent:
        return AppColors.secondary;
      case CompetencyLevel.assisted:
        return AppColors.locked;
    }
  }

  double _levelFraction(CompetencyLevel level) {
    switch (level) {
      case CompetencyLevel.assisted:
        return 0.34;
      case CompetencyLevel.competent:
        return 0.67;
      case CompetencyLevel.independent:
        return 1.0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final competencies = controller.competencies;
    final independentCount = competencies.where((c) => c.level == CompetencyLevel.independent).length;
    final competentCount = competencies.where((c) => c.level == CompetencyLevel.competent).length;
    final assistedCount = competencies.where((c) => c.level == CompetencyLevel.assisted).length;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(title: 'Competency Passport', showTrailing: false),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const Text(
              'Evidence-backed, not self-declared.',
              style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.secondary, AppColors.navy]),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                children: [
                  const Text(
                    'Overall Progress',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Colors.white70),
                  ),
                  const SizedBox(height: 14),
                  CircularProgressRing(
                    progress: competencies.isEmpty ? 0 : independentCount / competencies.length,
                    size: 90,
                    strokeWidth: 8,
                    color: AppColors.white,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${competencies.length}',
                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.white),
                        ),
                        const Text('Competencies', style: TextStyle(fontSize: 9.5, color: Colors.white70)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  StatNumberRow(
                    stats: [
                      StatNumberLabel(value: '$independentCount', label: 'Independent', color: AppColors.white),
                      StatNumberLabel(value: '$competentCount', label: 'Competent', color: AppColors.white),
                      StatNumberLabel(value: '$assistedCount', label: 'Assisted', color: AppColors.white),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            for (final sc in competencies) ...[
              Builder(
                builder: (context) {
                  final competency = DemoRepository.competencyById(sc.competencyId);
                  final color = _levelColor(sc.level);
                  return InkWell(
                    onTap: () => controller.openCompetency(competency.id),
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
                              Expanded(
                                child: Text(
                                  competency.name,
                                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                                ),
                              ),
                              Text(
                                sc.level.label,
                                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: color),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary, size: 18),
                            ],
                          ),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: _levelFraction(sc.level),
                              minHeight: 6,
                              backgroundColor: AppColors.indicatorInactive,
                              valueColor: AlwaysStoppedAnimation(color),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'View All Evidence',
              icon: Icons.fact_check_outlined,
              outlined: true,
              onPressed: () => Get.snackbar('Evidence', 'Evidence for each competency is available from its detail page.'),
            ),
          ],
        ),
      ),
    );
  }
}
