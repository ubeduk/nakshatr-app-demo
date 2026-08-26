import 'package:get/get.dart';

import '../../../app/state/demo_state_controller.dart';
import '../../../data/models/alumni_work.dart';

class AddAlumniWorkController extends GetxController {
  final DemoStateController demoState = Get.find<DemoStateController>();

  AlumniSubmissionState get state => demoState.alumniSubmissionState.value;

  void submit() => demoState.submitAlumniWork();
}
