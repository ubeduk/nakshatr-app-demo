import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/state/demo_state_controller.dart';
import '../../../data/models/mission.dart';
import '../../../data/repositories/demo_repository.dart';

class ApproachesController extends GetxController {
  final DemoStateController demoState = Get.find<DemoStateController>();
  late final Mission mission;

  @override
  void onInit() {
    super.onInit();
    final id = Get.parameters['id'] ?? DemoRepository.mission11.id;
    mission = DemoRepository.missionById(id);
  }

  // `mission12Completed.value` is read unconditionally so this getter always
  // registers an Rx dependency when used inside Obx/GetX — see the longer
  // note on DemoStateController.effectiveStatus for why the short-circuit
  // form (`... || demoState.mission12Completed.value`) is unsafe here.
  bool get isUnlocked {
    final mission12Done = demoState.mission12Completed.value;
    return mission.id != DemoRepository.mission12.id || mission12Done;
  }

  List<ApproachSummary> get approaches => DemoRepository.approachesForMission(mission.id);

  void openApproach(String id) => Get.toNamed(AppRoutes.approachDetailPath(id));
}
