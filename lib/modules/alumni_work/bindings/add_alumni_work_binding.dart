import 'package:get/get.dart';

import '../controllers/add_alumni_work_controller.dart';

class AddAlumniWorkBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AddAlumniWorkController>(() => AddAlumniWorkController());
  }
}
