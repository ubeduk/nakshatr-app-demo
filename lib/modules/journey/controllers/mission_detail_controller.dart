import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/state/demo_state_controller.dart';
import '../../../data/models/mission.dart';
import '../../../data/repositories/demo_repository.dart';

class MissionDetailController extends GetxController {
  final DemoStateController demoState = Get.find<DemoStateController>();
  late final Mission mission;

  @override
  void onInit() {
    super.onInit();
    final id = Get.parameters['id'] ?? DemoRepository.mission11.id;
    mission = DemoRepository.missionById(id);
  }

  MissionStatus get status => demoState.effectiveStatus(mission);

  void simulateCompletion() {
    demoState.completeMission12();
    Get.toNamed(AppRoutes.missionUnlockPath(mission.id));
  }

  void openApproaches() => Get.toNamed(AppRoutes.missionApproachesPath(mission.id));
}
