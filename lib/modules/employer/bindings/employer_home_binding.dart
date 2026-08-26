import 'package:get/get.dart';

import '../controllers/employer_home_controller.dart';

class EmployerHomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EmployerHomeController>(() => EmployerHomeController());
  }
}
