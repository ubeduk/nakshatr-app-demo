import 'package:get/get.dart';

import '../controllers/alumni_work_detail_controller.dart';

class AlumniWorkDetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.delete<AlumniWorkDetailController>();
    Get.lazyPut<AlumniWorkDetailController>(() => AlumniWorkDetailController());
  }
}
