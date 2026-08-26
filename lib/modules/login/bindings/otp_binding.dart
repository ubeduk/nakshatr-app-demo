import 'package:get/get.dart';
import 'package:nakshatr/modules/login/bindings/otp_controller.dart';


class OtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtpController>(
          () => OtpController(),
    );
  }
}