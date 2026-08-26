import 'package:get/get.dart';

import '../controllers/mission_detail_controller.dart';

class MissionDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.delete<MissionDetailController>();
    Get.lazyPut<MissionDetailController>(() => MissionDetailController());
  }
}
