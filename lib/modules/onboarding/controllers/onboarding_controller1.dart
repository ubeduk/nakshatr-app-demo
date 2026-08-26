import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';

class OnboardingController extends GetxController {
  late PageController pageController;

  final RxInt currentPage = 0.obs;

  final int totalPages = 3;

  @override
  void onInit() {
    super.onInit();

    pageController = PageController();
  }

  void nextPage() {
    if (currentPage.value < totalPages - 1) {
      pageController.nextPage(
        duration: const Duration(
          milliseconds: 450,
        ),
        curve: Curves.easeInOutCubic,
      );
    } else {
      finishOnboarding();
    }
  }

  void previousPage() {
    if (currentPage.value > 0) {
      pageController.previousPage(
        duration: const Duration(
          milliseconds: 400,
        ),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void onPageChanged(int index) {
    currentPage.value = index;
  }

  void skip() {
    finishOnboarding();
  }

  void finishOnboarding() {
    Get.offNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}