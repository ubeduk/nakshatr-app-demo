import 'package:get/get.dart';

import '../../../app/state/demo_state_controller.dart';

class RecruiterVisibilityController extends GetxController {
  final DemoStateController demoState = Get.find<DemoStateController>();

  void toggle(bool value) => demoState.setRecruiterVisibility(value);
}
