import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';

class LoginController extends GetxController {
  // ============================================================
  // MOBILE NUMBER
  // ============================================================

  final mobileController = TextEditingController();

  final mobileFocusNode = FocusNode();

  // ============================================================
  // LOADING
  // ============================================================

  final isLoading = false.obs;

  // ============================================================
  // SEND OTP
  // ============================================================

  Future<void> sendOtp() async {
    final mobile = mobileController.text.trim();

    // Validate mobile number
    if (mobile.isEmpty) {
      Get.snackbar(
        'Mobile Number Required',
        'Please enter your mobile number.',
        snackPosition: SnackPosition.BOTTOM,
      );

      return;
    }

    if (mobile.length != 10) {
      Get.snackbar(
        'Invalid Mobile Number',
        'Please enter a valid 10-digit mobile number.',
        snackPosition: SnackPosition.BOTTOM,
      );

      return;
    }

    // Start loading
    isLoading.value = true;

    // ----------------------------------------------------------
    // TEMPORARY DELAY
    // Replace this with your real OTP API later.
    // ----------------------------------------------------------

    await Future.delayed(
      const Duration(seconds: 1),
    );

    isLoading.value = false;

    // ----------------------------------------------------------
    // OPEN OTP SCREEN
    // ----------------------------------------------------------

    Get.toNamed(
      AppRoutes.otp,
      arguments: {
        'mobile': mobile,
      },
    );
  }

  // ============================================================
  // ON CLOSE
  // ============================================================

  @override
  void onClose() {
    mobileController.dispose();
    mobileFocusNode.dispose();

    super.onClose();
  }
}