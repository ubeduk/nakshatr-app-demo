import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../data/models/journey_day.dart';
import '../../../data/repositories/demo_repository.dart';

class JourneyController extends GetxController {
  List<JourneyDayEntry> get timeline => DemoRepository.journeyTimeline;

  final selectedTab = 0.obs;
  void selectTab(int index) => selectedTab.value = index;

  void openMission(String missionId) => Get.toNamed(AppRoutes.missionDetailPath(missionId));
}
