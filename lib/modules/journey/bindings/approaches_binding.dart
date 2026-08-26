import 'package:get/get.dart';

import '../controllers/approaches_controller.dart';

class ApproachesBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ApproachesController>(() => ApproachesController());
  }
}
