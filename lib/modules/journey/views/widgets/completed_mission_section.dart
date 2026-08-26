import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../data/models/competency.dart';
import '../../../../data/models/mission.dart';
import '../../../../data/repositories/demo_repository.dart';
import '../../../../widgets/avatar_stack.dart';
import '../../../../widgets/competency_chip.dart';
import '../../../../widgets/evidence_thumbnail.dart';
import '../../../../widgets/primary_button.dart';
import '../../../../widgets/section_header.dart';
import '../../../../widgets/verified_badge.dart';

class CompletedMissionSection extends StatelessWidget {
  const CompletedMissionSection({super.key, required this.mission, required this.onCompareApproaches});

  final Mission mission;
  final VoidCallback onCompareApproaches;

  @override
  Widget build(BuildContext context) {
    final evidenceList = DemoRepository.evidenceForMission(mission.id);
    final competencyEntries = mission.competencyIds
        .map((id) {
          final competency = DemoRepository.competencyById(id);
          final level = DemoRepository.studentCompetencyFor(id).level;
          return MapEntry<String, CompetencyLevel>(competency.name, level);
        })
        .toList(growable: false);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const VerifiedBadge(),
            Text(
              'Mission ${mission.day}',
              style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary, fontWeight: FontWeight.w600),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          mission.title,
          style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
        ),
        const SizedBox(height: 6),
        Text(
          mission.summary,
          style: const TextStyle(fontSize: 13.5, color: AppColors.textSecondary, height: 1.5),
        ),
        const SizedBox(height: 16),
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
                    const Text(
                      'Verified by',
                      style: TextStyle(fontSize: 10.5, color: AppColors.textSecondary),
                    ),
                    Text(
                      DemoRepository.instructorName,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                    ),
                  ],
                ),
              ),
              const Text(
                '2 days ago',
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
        if (evidenceList.isNotEmpty) ...[
          const SizedBox(height: 22),
          const SectionHeader(title: 'Your Evidence'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [for (final e in evidenceList) EvidenceThumbnail(evidence: e)],
          ),
        ],
        if (competencyEntries.isNotEmpty) ...[
          const SizedBox(height: 22),
          const SectionHeader(title: 'What You Demonstrated'),
          const SizedBox(height: 12),
          CompetencyChipRow(entries: competencyEntries),
        ],
        if (mission.approachIds.isNotEmpty) ...[
          const SizedBox(height: 26),
          PrimaryButton(
            label: 'View Approaches',
            icon: Icons.compare_arrows_rounded,
            onPressed: onCompareApproaches,
          ),
        ],
      ],
    );
  }
}
