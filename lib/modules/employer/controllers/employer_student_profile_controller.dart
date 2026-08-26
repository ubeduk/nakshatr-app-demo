import 'package:get/get.dart';

import '../../../app/state/demo_state_controller.dart';
import '../../../data/models/student.dart';
import '../../../data/repositories/demo_repository.dart';

class EmployerStudentProfileController extends GetxController {
  final DemoStateController demoState = Get.find<DemoStateController>();
  late final Student student;
  final RxBool inviteSent = false.obs;
  final RxBool profileSaved = false.obs;

  @override
  void onInit() {
    super.onInit();
    student = DemoRepository.aarav;
  }

  void inviteToApply() {
    inviteSent.value = true;
    demoState.sendInvitation();
  }

  void saveProfile() => profileSaved.value = true;
}
