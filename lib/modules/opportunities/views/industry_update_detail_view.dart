import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/models/industry_update.dart';
import '../../../widgets/status_pill.dart';
import '../controllers/industry_update_detail_controller.dart';

class IndustryUpdateDetailView extends GetView<IndustryUpdateDetailController> {
  const IndustryUpdateDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final update = controller.industryUpdate;
    final isDgca = update.category == UpdateCategory.dgca;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        title: const Text('Update', style: TextStyle(color: AppColors.textPrimary)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            StatusPill(
              label: isDgca ? 'DGCA Update' : 'Industry News',
              foreground: AppColors.secondary,
              background: AppColors.lightBlue,
              icon: isDgca ? Icons.policy_outlined : Icons.trending_up_rounded,
            ),
            const SizedBox(height: 12),
            Text(
              update.title,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 4),
            Text(
              update.dateLabel,
              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
            ),
            const SizedBox(height: 18),
            Text(
              update.summary,
              style: const TextStyle(fontSize: 13.5, color: AppColors.textPrimary, height: 1.6),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.lightBlue,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Why this matters to Nakshatr learners',
                    style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    update.relevance,
                    style: const TextStyle(fontSize: 12.5, color: AppColors.textPrimary, height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Source: ${update.source}',
              style: const TextStyle(fontSize: 11, color: AppColors.textSecondary, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
