import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';

class ClassroomAiController extends GetxController {
  static const observations = [
    'Check if the receiver is paired and powered.',
    'Check whether the command signal reaches the receiver output.',
    'Replace the flight controller outright.',
  ];

  static const evidenceChoices = ['Check receiver output', 'Replace motor', 'Search internet'];
  static const _correctEvidenceIndex = 0;

  final Rxn<int> selectedObservation = Rxn<int>();
  final Rxn<int> selectedEvidence = Rxn<int>();
  final RxBool evidenceCorrect = false.obs;
  final RxBool showHint = false.obs;

  void selectObservation(int index) => selectedObservation.value = index;

  void beginSession() => Get.toNamed(AppRoutes.classroomAiSession);

  void chooseEvidence(int index) {
    selectedEvidence.value = index;
    evidenceCorrect.value = index == _correctEvidenceIndex;
  }

  void toggleHint() => showHint.value = !showHint.value;

  void finishDemo() => Get.until((route) => route.settings.name == AppRoutes.home);
}
