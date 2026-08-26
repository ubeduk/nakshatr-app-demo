import 'package:get/get.dart';

import '../controllers/competency_passport_controller.dart';

class CompetencyPassportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CompetencyPassportController>(() => CompetencyPassportController());
  }
}
