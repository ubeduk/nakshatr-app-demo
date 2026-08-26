import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/state/demo_state_controller.dart';
import '../../../data/models/mission.dart';
import '../../../data/repositories/demo_repository.dart';

enum ExploreFilter { forYou, teams, approaches, alumni, topics }

class ExploreController extends GetxController {
  final DemoStateController demoState = Get.find<DemoStateController>();

  final selectedFilter = ExploreFilter.forYou.obs;
  final searchQuery = ''.obs;

  void selectFilter(ExploreFilter filter) => selectedFilter.value = filter;
  void updateSearch(String value) => searchQuery.value = value;

  bool get sameMissionUnlocked => demoState.mission12Completed.value;

  List<ApproachSummary> get sameMissionApproaches =>
      DemoRepository.approachesForMission(DemoRepository.mission12.id);

  void openApproach(String id) => Get.toNamed(AppRoutes.approachDetailPath(id));
  void openTeam(String id) => Get.toNamed(AppRoutes.teamPath(id));
  void openAlumniWork(String id) => Get.toNamed(AppRoutes.alumniWorkDetailPath(id));
  void openPreviousBatches() => Get.toNamed(AppRoutes.previousBatchPath(DemoRepository.batchNkt01.id));
  void openDiscussions() => Get.snackbar(
        'Discussions',
        'Not part of this demo — coming in a future update.',
      );
}
