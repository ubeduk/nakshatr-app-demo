import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../data/models/batch.dart';
import '../../../data/models/competency.dart';
import '../../../data/models/evidence.dart';
import '../../../data/models/journey_day.dart';
import '../../../data/models/mission.dart';
import '../../../data/models/student.dart';
import '../../../data/models/team.dart';
import '../../../data/repositories/demo_repository.dart';

class StudentProfileController extends GetxController {
  final Student student = DemoRepository.aarav;
  final Team team = DemoRepository.teamVega;
  final Batch batch = DemoRepository.batchNkt01;

  int get verifiedEvidenceCount => DemoRepository.evidence.length;

  int get independentCompetencyCount =>
      DemoRepository.studentCompetencies.where((sc) => sc.level == CompetencyLevel.independent).length;

  List<Evidence> get allEvidence => DemoRepository.evidence;

  /// Mission history so far — completed + the current active mission, in
  /// reverse-chronological order (most recent first). Excludes the still-
  /// locked days shown in full on the Journey tab.
  List<JourneyDayEntry> get missionHistory =>
      DemoRepository.journeyTimeline.where((e) => e.status != MissionStatus.locked).toList().reversed.toList();

  void openPassport() => Get.toNamed(AppRoutes.competencyPassport);
  void openRecruiterVisibility() => Get.toNamed(AppRoutes.recruiterVisibility);
  void openTeam() => Get.toNamed(AppRoutes.teamPath(team.id));
  void openBatch() => Get.toNamed(AppRoutes.batchPath(batch.id));
  void openMission(String id) => Get.toNamed(AppRoutes.missionDetailPath(id));
}
