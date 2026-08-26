import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/models/mission.dart';
import '../../../widgets/app_top_bar.dart';
import '../controllers/mission_detail_controller.dart';
import 'widgets/active_mission_section.dart';
import 'widgets/completed_mission_section.dart';

class MissionDetailView extends GetView<MissionDetailController> {
  const MissionDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppTopBar(title: 'Mission ${controller.mission.day}'),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Obx(
            () => controller.status == MissionStatus.completed
                ? CompletedMissionSection(
                    mission: controller.mission,
                    onCompareApproaches: controller.openApproaches,
                  )
                : ActiveMissionSection(
                    mission: controller.mission,
                    onSimulateCompletion: controller.simulateCompletion,
                  ),
          ),
        ),
      ),
    );
  }
}
