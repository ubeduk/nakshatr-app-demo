import 'dart:async';

import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';

class SplashController extends GetxController {
  final RxDouble progress = 0.0.obs;

  final RxBool isLoading = true.obs;

  Timer? _progressTimer;

  @override
  void onInit() {
    super.onInit();

    startSplash();
  }

  Future<void> startSplash() async {
    await _runProgress();

    await _restoreSession();

    await _checkMinimumVersion();

    await _checkMaintenance();

    _navigate();
  }

  // ------------------------------------------------------------
  // PROGRESS
  // ------------------------------------------------------------

  Future<void> _runProgress() async {
    const totalSteps = 30;

    for (int i = 0; i <= totalSteps; i++) {
      await Future.delayed(
        const Duration(milliseconds: 80),
      );

      progress.value = i / totalSteps;
    }
  }

  // ------------------------------------------------------------
  // SESSION
  // ------------------------------------------------------------

  Future<void> _restoreSession() async {
    /*
      Replace this with your actual auth repository.

      Example:

      final token = await storage.read('access_token');

      if (token != null) {
        await authRepository.refreshToken();
      }
    */

    await Future.delayed(
      const Duration(milliseconds: 300),
    );
  }

  // ------------------------------------------------------------
  // VERSION
  // ------------------------------------------------------------

  Future<void> _checkMinimumVersion() async {
    /*
      Call backend here.

      Example:

      final config = await configRepository.getAppConfig();

      if (config.forceUpdate) {
        ...
      }
    */

    await Future.delayed(
      const Duration(milliseconds: 200),
    );
  }

  // ------------------------------------------------------------
  // MAINTENANCE
  // ------------------------------------------------------------

  Future<void> _checkMaintenance() async {
    /*
      Backend maintenance check.

      Example:

      final maintenance =
          await configRepository.checkMaintenance();

      if (maintenance) {
        Get.offNamed(AppRoutes.maintenance);
      }
    */

    await Future.delayed(
      const Duration(milliseconds: 200),
    );
  }

  // ------------------------------------------------------------
  // NAVIGATION
  // ------------------------------------------------------------

  void _navigate() {
    isLoading.value = false;

    // ----------------------------------------------------------
    // TEMPORARY V1
    // ----------------------------------------------------------
    //
    // Until authentication is connected, send everyone to
    // onboarding.
    //
    // Later:
    //
    // authenticated -> Home
    // new user       -> Onboarding
    // unauthenticated -> Login
    //

    Get.offNamed(
      AppRoutes.welcome,
    );
  }

  @override
  void onClose() {
    _progressTimer?.cancel();

    super.onClose();
  }
}