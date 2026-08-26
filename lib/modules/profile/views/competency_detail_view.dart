import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/demo_ids.dart';
import '../../../data/models/competency.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/app_top_bar.dart';
import '../../../widgets/circular_badge_icon.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/verified_badge.dart';
import '../controllers/competency_detail_controller.dart';

class CompetencyDetailView extends GetView<CompetencyDetailController> {
  const CompetencyDetailView({super.key});

  static const _levels = [
    CompetencyLevel.assisted,
    CompetencyLevel.competent,
    CompetencyLevel.independent,
  ];

  IconData _iconFor(String competencyId) {
    switch (competencyId) {
      case DemoIds.competencySystemDiagnosis:
        return Icons.shield_outlined;
      case DemoIds.competencyEvidenceTroubleshooting:
        return Icons.fact_check_outlined;
      case DemoIds.competencyTeamCommunication:
        return Icons.groups_outlined;
      case DemoIds.competencyTransferContext:
        return Icons.swap_horiz_rounded;
      default:
        return Icons.badge_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final competency = controller.competency;
    final sc = controller.studentCompetency;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(title: 'Competency Detail', showTrailing: false),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            CircularBadgeIcon(icon: _iconFor(competency.id)),
            const SizedBox(height: 14),
            Text(
              competency.name,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 6),
            Text(
              competency.definition,
              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5),
            ),
            const SizedBox(height: 24),
            Row(
              children: List.generate(_levels.length * 2 - 1, (i) {
                if (i.isOdd) {
                  return Expanded(
                    child: Container(height: 2, color: AppColors.indicatorInactive),
                  );
                }
                final level = _levels[i ~/ 2];
                final reached = _levels.indexOf(sc.level) >= _levels.indexOf(level);
                return Column(
                  children: [
                    Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: reached ? AppColors.secondary : AppColors.indicatorInactive,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      level.label,
                      style: TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w600,
                        color: reached ? AppColors.secondary : AppColors.textSecondary,
                      ),
                    ),
                  ],
                );
              }),
            ),
            const SizedBox(height: 24),
            SectionHeader(title: 'Evidence (${sc.evidenceMissionIds.length})'),
            const SizedBox(height: 10),
            for (final label in sc.evidenceMissionIds) ...[
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.indicatorInactive),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.fact_check_outlined, color: AppColors.secondary),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                          Text(
                            'Verified by ${DemoRepository.instructorName}',
                            style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    const VerifiedBadge(),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 12),
            PrimaryButton(
              label: 'View All Evidence',
              icon: Icons.folder_outlined,
              outlined: true,
              onPressed: () => Get.snackbar('Evidence', 'This lists every verified evidence item for this competency.'),
            ),
          ],
        ),
      ),
    );
  }
}
