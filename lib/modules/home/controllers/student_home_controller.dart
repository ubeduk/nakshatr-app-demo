import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../data/models/mission.dart';
import '../../../data/models/student.dart';
import '../../../data/models/team.dart';
import '../../../data/repositories/demo_repository.dart';

class StudentHomeController extends GetxController {
  final Student student = DemoRepository.aarav;
  final Team team = DemoRepository.teamVega;

  // Tutorial spotlight target.
  final currentMissionCardKey = GlobalKey();

  Mission get currentMission => DemoRepository.missionById(student.currentMissionId);
  Mission get lastVerifiedMission => DemoRepository.mission11;

  void openMission(String id) => Get.toNamed(AppRoutes.missionDetailPath(id));
  void openTeam(String id) => Get.toNamed(AppRoutes.teamPath(id));
  void openOpportunity(String id) => Get.toNamed(AppRoutes.opportunityDetailPath(id));
  void openClassroomAi() => Get.toNamed(AppRoutes.classroomAi);
}
