import 'package:get/get.dart';

import '../controllers/classroom_ai_controller.dart';

class ClassroomAiBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ClassroomAiController>(() => ClassroomAiController(), fenix: true);
  }
}
