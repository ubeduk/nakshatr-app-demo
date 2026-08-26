import 'package:get/get.dart';

import '../controllers/employer_talent_controller.dart';

class EmployerTalentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EmployerTalentController>(() => EmployerTalentController());
  }
}
