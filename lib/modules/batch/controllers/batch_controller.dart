import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../data/models/batch.dart';
import '../../../data/models/team.dart';
import '../../../data/repositories/demo_repository.dart';

class BatchController extends GetxController {
  late final Batch batch;

  @override
  void onInit() {
    super.onInit();
    batch = DemoRepository.batchById(Get.parameters['id'] ?? DemoRepository.batchNkt01.id);
  }

  List<Team> get teams => DemoRepository.allBatchTeams;

  void openTeam(String id) => Get.toNamed(AppRoutes.teamPath(id));
  void openPreviousBatches() => Get.toNamed(AppRoutes.previousBatchPath(batch.id));
}
