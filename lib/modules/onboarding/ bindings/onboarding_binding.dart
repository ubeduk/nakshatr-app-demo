import 'package:get/get.dart';
import 'package:nakshatr/modules/onboarding/controllers/onboarding_controller.dart';

class WelcomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WelcomeController>(
          () => WelcomeController(),
    );
  }
}