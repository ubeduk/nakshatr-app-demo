import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../data/models/batch.dart';
import '../../../data/repositories/demo_repository.dart';

class PreviousBatchController extends GetxController {
  late final Batch previousBatch;

  @override
  void onInit() {
    super.onInit();
    // The current batch's id arrives via :id; the previous batch is always
    // the one graduated cohort modeled in this demo dataset.
    previousBatch = DemoRepository.batchNkt00;
  }

  static const topTeamNames = ['Team Phoenix', 'Team Skyfire', 'Team Horizon'];

  void openAlumniWork(String id) => Get.toNamed(AppRoutes.alumniWorkDetailPath(id));
}
