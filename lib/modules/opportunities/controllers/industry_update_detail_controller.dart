import 'package:get/get.dart';

import '../../../data/models/industry_update.dart';
import '../../../data/repositories/demo_repository.dart';

class IndustryUpdateDetailController extends GetxController {
  late final IndustryUpdate industryUpdate;

  @override
  void onInit() {
    super.onInit();
    final id = Get.parameters['id'] ?? DemoRepository.industryUpdates.first.id;
    industryUpdate = DemoRepository.industryUpdateById(id);
  }
}
