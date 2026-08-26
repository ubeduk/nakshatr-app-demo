import 'package:get/get.dart';

import '../controllers/industry_update_detail_controller.dart';

class IndustryUpdateDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.delete<IndustryUpdateDetailController>();
    Get.lazyPut<IndustryUpdateDetailController>(() => IndustryUpdateDetailController());
  }
}
