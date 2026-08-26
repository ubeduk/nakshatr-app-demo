import 'package:get/get.dart';

import '../controllers/persona_selector_controller.dart';

class PersonaSelectorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PersonaSelectorController>(() => PersonaSelectorController());
  }
}
