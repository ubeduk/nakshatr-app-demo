import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/state/demo_state_controller.dart';
import '../../../data/repositories/demo_repository.dart';

class EmployerTalentController extends GetxController {
  static const filterLabels = ['All Skills', 'Batch', 'Availability'];

  final DemoStateController demoState = Get.find<DemoStateController>();
  final selectedFilter = 0.obs;

  bool get hasVisibleTalent => demoState.recruiterVisibility.value;

  void selectFilter(int index) => selectedFilter.value = index;
  void openAarav() => Get.toNamed(AppRoutes.employerStudentProfilePath(DemoRepository.aarav.id));
}
