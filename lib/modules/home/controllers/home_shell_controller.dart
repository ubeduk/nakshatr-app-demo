import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../data/models/persona.dart';
import '../../../widgets/tutorial/tutorial_prefs.dart';

class HomeShellController extends GetxController {
  final currentIndex = 0.obs;
  late final Persona persona;

  // Nav bar spotlight targets, in AppBottomNavBar order: Home, Journey,
  // center hub, Opportunities, Me.
  final navHomeKey = GlobalKey();
  final navJourneyKey = GlobalKey();
  final navExploreKey = GlobalKey();
  final navOpportunitiesKey = GlobalKey();
  final navMeKey = GlobalKey();

  List<GlobalKey?> get navItemKeys => [navHomeKey, navJourneyKey, navExploreKey, navOpportunitiesKey, navMeKey];

  final showTutorial = false.obs;

  String get _tutorialPersonaKey => persona == Persona.alumni ? 'alumni' : 'student';

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    persona = args is Map && args['persona'] is Persona ? args['persona'] as Persona : Persona.student;
  }

  @override
  void onReady() {
    super.onReady();
    _maybeShowTutorial();
  }

  Future<void> _maybeShowTutorial() async {
    final seen = await TutorialPrefs.hasSeen(_tutorialPersonaKey);
    if (!seen) showTutorial.value = true;
  }

  void replayTutorial() => showTutorial.value = true;

  void dismissTutorial() {
    showTutorial.value = false;
    TutorialPrefs.markSeen(_tutorialPersonaKey);
  }

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
