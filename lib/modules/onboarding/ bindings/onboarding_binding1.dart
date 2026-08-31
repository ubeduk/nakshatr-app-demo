import 'package:get/get.dart';
import 'package:nakshatr/modules/onboarding/controllers/onboarding_controller1.dart';


class OnboardingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OnboardingController>(
          () => OnboardingController(),
    );
  }
}