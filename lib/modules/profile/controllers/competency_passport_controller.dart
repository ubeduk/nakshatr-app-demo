import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../data/models/competency.dart';
import '../../../data/repositories/demo_repository.dart';

class CompetencyPassportController extends GetxController {
  List<StudentCompetency> get competencies => DemoRepository.studentCompetencies;

  void openCompetency(String id) => Get.toNamed(AppRoutes.competencyDetailPath(id));
}
