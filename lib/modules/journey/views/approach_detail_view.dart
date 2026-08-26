import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../widgets/app_top_bar.dart';
import '../../../widgets/photo_banner.dart';
import '../../../widgets/section_header.dart';
import '../controllers/approach_detail_controller.dart';

class ApproachDetailView extends GetView<ApproachDetailController> {
  const ApproachDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final approach = controller.approach;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppTopBar(title: '${approach.teamName} Approach', showTrailing: false),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const PhotoBanner(icon: Icons.settings_input_antenna_rounded, height: 150),
            const SizedBox(height: 18),
            Text(
              approach.title,
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 16),
            const SectionHeader(title: 'Overview'),
            const SizedBox(height: 8),
            Text(
              approach.summary,
              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.55),
            ),
            if (approach.keySteps.isNotEmpty) ...[
              const SizedBox(height: 20),
              const SectionHeader(title: 'Key Steps'),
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
                    for (var i = 0; i < approach.keySteps.length; i++)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 5),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 20,
                              height: 20,
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(color: AppColors.lightBlue, shape: BoxShape.circle),
                              child: Text(
                                '${i + 1}',
                                style: const TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: AppColors.secondary),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                approach.keySteps[i],
                                style: const TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.4),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 20),
            const SectionHeader(title: 'Results'),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.lightBlue,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                approach.discovery,
                style: const TextStyle(fontSize: 13, color: AppColors.textPrimary, height: 1.55),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
