import 'package:get/get.dart';

import '../controllers/competency_detail_controller.dart';

class CompetencyDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.delete<CompetencyDetailController>();
    Get.lazyPut<CompetencyDetailController>(() => CompetencyDetailController());
  }
}
