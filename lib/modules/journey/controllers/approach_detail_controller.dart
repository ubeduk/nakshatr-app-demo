import 'package:get/get.dart';

import '../../../data/models/mission.dart';
import '../../../data/repositories/demo_repository.dart';

class ApproachDetailController extends GetxController {
  late final ApproachSummary approach;

  @override
  void onInit() {
    super.onInit();
    final id = Get.parameters['id'] ?? DemoRepository.approaches.first.id;
    approach = DemoRepository.approachById(id);
  }
}
