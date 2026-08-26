import 'package:get/get.dart';

import '../state/demo_state_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<DemoStateController>(DemoStateController(), permanent: true);
  }
}
