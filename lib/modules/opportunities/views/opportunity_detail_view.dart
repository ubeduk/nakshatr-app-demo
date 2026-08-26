import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/models/opportunity.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/app_top_bar.dart';
import '../../../widgets/photo_banner.dart';
import '../../../widgets/primary_button.dart';
import '../../../widgets/section_header.dart';
import '../../../widgets/status_pill.dart';
import '../controllers/opportunity_detail_controller.dart';

class OpportunityDetailView extends GetView<OpportunityDetailController> {
  const OpportunityDetailView({super.key});

  IconData _bannerIcon(OpportunityType type) {
    switch (type) {
      case OpportunityType.internship:
        return Icons.work_outline_rounded;
      case OpportunityType.competition:
        return Icons.emoji_events_outlined;
      case OpportunityType.fieldTest:
        return Icons.agriculture_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final opportunity = controller.opportunity;
    final org = controller.organization;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const AppTopBar(title: 'Opportunity', showTrailing: false),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            PhotoBanner(icon: _bannerIcon(opportunity.type), height: 140),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: Text(
                    org.name,
                    style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
                  ),
                ),
                if (org.verified)
                  const StatusPill(
                    label: 'Verified Organization',
                    foreground: AppColors.success,
                    background: AppColors.successBackground,
                    icon: Icons.verified_rounded,
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              opportunity.title,
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 16),
            _InfoRow(icon: Icons.place_outlined, label: opportunity.location),
            _InfoRow(icon: Icons.schedule_rounded, label: opportunity.duration),
            _InfoRow(icon: Icons.event_outlined, label: opportunity.deadlineLabel),
            _InfoRow(icon: Icons.rule_rounded, label: opportunity.eligibility),
            const SizedBox(height: 20),
            const SectionHeader(title: 'About'),
            const SizedBox(height: 8),
            Text(
              opportunity.about,
              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.55),
            ),
            if (opportunity.relatedCompetencyIds.isNotEmpty) ...[
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.lightBlue,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  'Relevant to your verified '
                  '${DemoRepository.competencyById(opportunity.relatedCompetencyIds.first).name} competency.',
                  style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary, height: 1.4),
                ),
              ),
            ],
            const SizedBox(height: 28),
            Obx(
              () => PrimaryButton(
                label: controller.interestState == InterestState.interestSent
                    ? 'Interest Sent'
                    : "I'm Interested",
                icon: controller.interestState == InterestState.interestSent
                    ? Icons.check_circle_rounded
                    : Icons.send_rounded,
                onPressed: controller.interestState == InterestState.interestSent
                    ? null
                    : controller.expressInterest,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Icon(icon, size: 17, color: AppColors.textSecondary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(label, style: const TextStyle(fontSize: 13, color: AppColors.textPrimary)),
          ),
        ],
      ),
    );
  }
}
