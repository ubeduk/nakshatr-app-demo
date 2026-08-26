import 'package:get/get.dart';

import '../controllers/recruiter_visibility_controller.dart';

class RecruiterVisibilityBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RecruiterVisibilityController>(() => RecruiterVisibilityController());
  }
}
