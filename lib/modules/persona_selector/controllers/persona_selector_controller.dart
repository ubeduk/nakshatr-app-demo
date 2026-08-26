import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/state/demo_state_controller.dart';
import '../../../data/models/persona.dart';
import '../../../widgets/tutorial/tutorial_prefs.dart';

class PersonaSelectorController extends GetxController {
  final DemoStateController _demoState = Get.find<DemoStateController>();

  void enter(Persona persona) {
    _demoState.selectPersona(persona);
    if (persona == Persona.employer) {
      Get.offAllNamed(AppRoutes.employerHome);
    } else {
      Get.offAllNamed(AppRoutes.home, arguments: {'persona': persona});
    }
  }

  void resetDemo() {
    _demoState.demoReset();
    TutorialPrefs.resetAll();
    Get.snackbar('Demo Reset', 'All demo state and tours have been reset.');
  }
}
