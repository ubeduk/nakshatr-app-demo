import 'package:get/get.dart';

import '../controllers/mission_detail_controller.dart';

/// MissionDetailController is already alive (pushed from mission_detail),
/// so this binding just guarantees it resolves if unlock is ever opened
/// directly rather than in-flow.
class MissionUnlockBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<MissionDetailController>()) {
      Get.lazyPut<MissionDetailController>(() => MissionDetailController());
    }
  }
}
