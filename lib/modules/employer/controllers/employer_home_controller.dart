import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/routes/app_routes.dart';
import '../../../app/state/demo_state_controller.dart';
import '../../../data/models/organization.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/tutorial/tutorial_prefs.dart';

class EmployerHomeController extends GetxController {
  final DemoStateController demoState = Get.find<DemoStateController>();
  final Organization org = DemoRepository.aeroField;

  // Tutorial spotlight targets.
  final discoverCardKey = GlobalKey();
  final myOpportunitiesKey = GlobalKey();
  final invitationsKey = GlobalKey();
  final recommendedTalentKey = GlobalKey();

  final showTutorial = false.obs;

  int get activeOpportunityCount =>
      DemoRepository.opportunities.where((o) => o.orgId == org.id).length;

  @override
  void onReady() {
    super.onReady();
    _maybeShowTutorial();
  }

  Future<void> _maybeShowTutorial() async {
    final seen = await TutorialPrefs.hasSeen('employer');
    if (!seen) showTutorial.value = true;
  }

  void replayTutorial() => showTutorial.value = true;

  void dismissTutorial() {
    showTutorial.value = false;
    TutorialPrefs.markSeen('employer');
  }

  void openTalentDiscovery() => Get.toNamed(AppRoutes.employerTalent);
  void viewOpportunities() => Get.snackbar(
        'My Opportunities',
        DemoRepository.opportunities
            .where((o) => o.orgId == org.id)
            .map((o) => o.title)
            .join(', '),
      );
  void openAarav() => Get.toNamed(AppRoutes.employerStudentProfilePath(DemoRepository.aarav.id));
  void switchPersona() => Get.offAllNamed(AppRoutes.personaSelector);
}
