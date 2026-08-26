import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/state/demo_state_controller.dart';
import '../../../app/theme/app_colors.dart';
import '../../../data/models/industry_update.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/fade_slide_in.dart';
import '../../../widgets/filter_chip_bar.dart';
import '../../../widgets/opportunity_card.dart';
import '../../../widgets/section_header.dart';
import '../controllers/opportunities_controller.dart';

class OpportunitiesView extends GetView<OpportunitiesController> {
  const OpportunitiesView({super.key});

  @override
  Widget build(BuildContext context) {
    final demoState = Get.find<DemoStateController>();

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          FadeSlideIn(
            index: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Opportunities',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                ),
                const Text(
                  'Verified, curated — connected to what you\'ve demonstrated.',
                  style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FadeSlideIn(
            index: 1,
            child: Obx(
              () => FilterChipBar(
                options: OpportunitiesController.filterLabels,
                selectedIndex: controller.selectedFilter.value,
                onSelected: controller.selectFilter,
              ),
            ),
          ),
          const SizedBox(height: 16),
          FadeSlideIn(
            index: 2,
            child: Obx(
              () => Column(
                children: [
                  for (final opportunity in controller.opportunities) ...[
                    Obx(() {
                      final org = DemoRepository.organizationById(opportunity.orgId);
                      return OpportunityCard(
                        title: opportunity.title,
                        orgName: org.name,
                        type: opportunity.type,
                        location: opportunity.location,
                        deadlineLabel: opportunity.deadlineLabel,
                        orgVerified: org.verified,
                        interestState: demoState.interestFor(opportunity.id),
                        onTap: () => controller.openOpportunity(opportunity.id),
                      );
                    }),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          FadeSlideIn(
            index: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SectionHeader(title: 'Industry & Regulatory Updates'),
                const SizedBox(height: 10),
                for (final update in controller.updates) ...[
                  InkWell(
                    onTap: () => controller.openUpdate(update.id),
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
                          Icon(
                            update.category == UpdateCategory.dgca
                                ? Icons.policy_outlined
                                : Icons.trending_up_rounded,
                            color: AppColors.secondary,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  update.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  update.dateLabel,
                                  style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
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
        ],
      ),
    );
  }
}
