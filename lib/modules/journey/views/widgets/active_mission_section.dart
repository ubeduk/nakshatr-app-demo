import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../data/models/mission.dart';
import '../../../../widgets/checklist_row.dart';
import '../../../../widgets/hero_state_card.dart';
import '../../../../widgets/primary_button.dart';
import '../../../../widgets/section_header.dart';

class ActiveMissionSection extends StatelessWidget {
  const ActiveMissionSection({super.key, required this.mission, required this.onSimulateCompletion});

  final Mission mission;
  final VoidCallback onSimulateCompletion;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Mission ${mission.day}',
          style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 14),
        const HeroStateCard(
          icon: Icons.lock_rounded,
          title: 'Locked',
          message: 'Complete this mission to unlock other team approaches.',
          color: AppColors.warning,
          background: AppColors.warningBackground,
        ),
        const SizedBox(height: 24),
        const SectionHeader(title: 'Mission Brief'),
        const SizedBox(height: 10),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.indicatorInactive),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                mission.title,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 6),
              Text(
                mission.summary,
                style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        const SectionHeader(title: 'Deliverables'),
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
              ChecklistRow(text: 'Root cause identified', checked: true),
              ChecklistRow(text: 'Fix implemented', checked: false),
              ChecklistRow(text: 'Flight controller responds', checked: false),
            ],
          ),
        ),
        const SizedBox(height: 26),
        PrimaryButton(
          label: 'Simulate Mission Completion',
          icon: Icons.check_circle_outline_rounded,
          onPressed: onSimulateCompletion,
        ),
      ],
    );
  }
}
