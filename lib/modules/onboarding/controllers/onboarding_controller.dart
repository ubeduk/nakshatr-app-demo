import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';

class WelcomeController extends GetxController {

  void startOnboarding() {
    Get.toNamed(
      AppRoutes.onboarding,
    );
  }

  void skip() {
    Get.toNamed(
      AppRoutes.onboarding,
    );
  }
}