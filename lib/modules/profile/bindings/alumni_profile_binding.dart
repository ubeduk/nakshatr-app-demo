import 'package:get/get.dart';

import '../controllers/alumni_profile_controller.dart';

class AlumniProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AlumniProfileController>(() => AlumniProfileController());
  }
}
