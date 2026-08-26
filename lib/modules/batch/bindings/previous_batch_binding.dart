import 'package:get/get.dart';

import '../controllers/previous_batch_controller.dart';

class PreviousBatchBinding extends Bindings {
  @override
  void dependencies() {
    Get.delete<PreviousBatchController>();
    Get.lazyPut<PreviousBatchController>(() => PreviousBatchController());
  }
}
