import 'package:get/get.dart';

import '../controllers/approach_detail_controller.dart';

class ApproachDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.delete<ApproachDetailController>();
    Get.lazyPut<ApproachDetailController>(() => ApproachDetailController());
  }
}
