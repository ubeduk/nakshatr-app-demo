import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/checklist_row.dart';
import '../../../widgets/photo_banner.dart';
import '../../../widgets/primary_button.dart';
import '../controllers/classroom_ai_controller.dart';

class ClassroomAiIntroView extends GetView<ClassroomAiController> {
  const ClassroomAiIntroView({super.key});

  static const _goals = [
    'Identify possible causes',
    'Test and isolate the fault',
    'Restore reliable communication',
  ];

  @override
  Widget build(BuildContext context) {
    final mission = DemoRepository.mission12;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        title: const Text('Classroom AI (Demo)', style: TextStyle(color: AppColors.textPrimary)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            const PhotoBanner(icon: Icons.flight_takeoff_rounded, height: 160),
            const SizedBox(height: 20),
            Text(
              mission.title,
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 14),
            const Text(
              'Your Mission',
              style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 6),
            Text(
              mission.summary,
              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.55),
            ),
            const SizedBox(height: 20),
            const Text(
              'Your Goals',
              style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 8),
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
                children: [for (final goal in _goals) ChecklistRow(text: goal, checked: false)],
              ),
            ),
            const SizedBox(height: 28),
            PrimaryButton(
              label: "Let's Begin",
              icon: Icons.arrow_forward_rounded,
              onPressed: controller.beginSession,
            ),
          ],
        ),
      ),
    );
  }
}
