import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../data/models/competency.dart';
import '../../../data/models/team.dart';
import '../../../data/repositories/demo_repository.dart';

class TeamController extends GetxController {
  late final Team team;

  @override
  void onInit() {
    super.onInit();
    team = DemoRepository.teamById(Get.parameters['id'] ?? DemoRepository.teamVega.id);
  }

  bool get isVega => team.id == DemoRepository.teamVega.id;

  List<StudentCompetency> get competencies => DemoRepository.studentCompetencies;

  void openBatch() => Get.toNamed(AppRoutes.batchPath(team.batchId));
  void openMission(String id) => Get.toNamed(AppRoutes.missionDetailPath(id));
}
