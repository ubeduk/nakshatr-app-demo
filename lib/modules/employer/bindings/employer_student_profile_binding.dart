import 'package:get/get.dart';

import '../controllers/employer_student_profile_controller.dart';

class EmployerStudentProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.delete<EmployerStudentProfileController>();
    Get.lazyPut<EmployerStudentProfileController>(() => EmployerStudentProfileController());
  }
}
