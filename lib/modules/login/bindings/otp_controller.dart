import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';

class OtpController extends GetxController {
  final otpController = TextEditingController();

  final otpFocusNode = FocusNode();

  final isLoading = false.obs;

  final secondsRemaining = 30.obs;

  Timer? _timer;

  String mobileNumber = '';

  @override
  void onInit() {
    super.onInit();

    mobileNumber =
        Get.arguments?['mobile'] ?? '';

    startTimer();
  }

  // ============================================================
  // TIMER
  // ============================================================

  void startTimer() {
    _timer?.cancel();

    secondsRemaining.value = 30;

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (secondsRemaining.value > 0) {
          secondsRemaining.value--;
        } else {
          timer.cancel();
        }
      },
    );
  }

  // ============================================================
  // VERIFY OTP
  // ============================================================

  void verifyOtp() {
    final otp = otpController.text.trim();

    if (otp.length != 6) {
      Get.snackbar(
        'Invalid OTP',
        'Please enter the 6-digit OTP.',
        snackPosition: SnackPosition.BOTTOM,
      );

      return;
    }

    _verifyOtp();
  }

  Future<void> _verifyOtp() async {
    isLoading.value = true;

    await Future.delayed(
      const Duration(seconds: 1),
    );

    isLoading.value = false;

    // Replace this with your real API verification.

    Get.offAllNamed(
      AppRoutes.home,
    );
  }

  // ============================================================
  // RESEND OTP
  // ============================================================

  void resendOtp() {
    if (secondsRemaining.value != 0) {
      return;
    }

    otpController.clear();

    startTimer();

    Get.snackbar(
      'OTP Sent',
      'A new OTP has been sent to your mobile number.',
      snackPosition: SnackPosition.BOTTOM,
    );

    // Connect your resend OTP API here.
  }

  // ============================================================
  // CHANGE NUMBER
  // ============================================================

  void changeNumber() {
    Get.back();
  }

  @override
  void onClose() {
    _timer?.cancel();

    otpController.dispose();
    otpFocusNode.dispose();

    super.onClose();
  }
}