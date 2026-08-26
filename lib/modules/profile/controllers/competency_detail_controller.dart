import 'package:get/get.dart';

import '../../../data/models/competency.dart';
import '../../../data/repositories/demo_repository.dart';

class CompetencyDetailController extends GetxController {
  late final Competency competency;
  late final StudentCompetency studentCompetency;

  @override
  void onInit() {
    super.onInit();
    final id = Get.parameters['id'] ?? DemoRepository.competencyCatalog.first.id;
    competency = DemoRepository.competencyById(id);
    studentCompetency = DemoRepository.studentCompetencyFor(id);
  }
}
