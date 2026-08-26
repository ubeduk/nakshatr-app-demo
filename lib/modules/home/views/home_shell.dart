import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/models/persona.dart';
import '../../../widgets/app_bottom_nav_bar.dart';
import '../../../widgets/tutorial/tutorial_overlay.dart';
import '../../../widgets/tutorial/tutorial_step.dart';
import '../../explore/views/explore_view.dart';
import '../../journey/views/journey_view.dart';
import '../../opportunities/views/opportunities_view.dart';
import '../../profile/views/alumni_profile_view.dart';
import '../../profile/views/student_profile_view.dart';
import '../controllers/alumni_home_controller.dart';
import '../controllers/home_shell_controller.dart';
import '../controllers/student_home_controller.dart';
import 'alumni_home_view.dart';
import 'student_home_view.dart';

/// Main app shell: hosts the 5 primary destinations (Home, Journey, Fly/
/// Explore, Opportunities, Me) behind the floating capsule bottom nav bar.
/// Tab 0 (Home) and tab 4 (Me) render persona-specific content; the rest are
/// shared between the Student and Alumni personas.
class HomeShell extends GetView<HomeShellController> {
  const HomeShell({super.key});

  List<TutorialStep> _tourSteps(bool isAlumni) {
    final navSteps = [
      TutorialStep(
        key: controller.navHomeKey,
        icon: Icons.home_rounded,
        title: 'Home',
        description: isAlumni
            ? 'Your verified course record and alumni work, at a glance.'
            : 'Your dashboard — mission status, team, and updates at a glance.',
      ),
      TutorialStep(
        key: controller.navJourneyKey,
        icon: Icons.route_rounded,
        title: 'Journey',
        description: 'The full 30-day timeline of every mission, completed or ahead.',
      ),
      TutorialStep(
        key: controller.navExploreKey,
        icon: Icons.travel_explore_rounded,
        title: 'Explore',
        description: 'Compare approaches with other teams once a mission is verified.',
      ),
      TutorialStep(
        key: controller.navOpportunitiesKey,
        icon: Icons.work_outline_rounded,
        title: 'Opportunities',
        description: 'Internships, competitions, and field-testing roles matched to what you\'ve verified.',
      ),
      TutorialStep(
        key: controller.navMeKey,
        icon: Icons.person_outline_rounded,
        title: 'Me',
        description: isAlumni
            ? 'Your identity, verified record, and alumni work in one place.'
            : 'Your Competency Passport, evidence, and who can discover your profile.',
      ),
    ];

    if (isAlumni) {
      final alumniController = Get.find<AlumniHomeController>();
      return [
        const TutorialStep(
          title: 'Welcome back, Mira 👋',
          description: 'Here\'s a quick look at what\'s new for alumni.',
          icon: Icons.waving_hand_rounded,
        ),
        TutorialStep(
          key: alumniController.yourJourneyCardKey,
          icon: Icons.workspace_premium_outlined,
          title: 'Your Journey',
          description: 'Your verified course record, always available — tap View Certificate anytime.',
        ),
        ...navSteps,
      ];
    }

    final studentController = Get.find<StudentHomeController>();
    return [
      const TutorialStep(
        title: 'Welcome to Nakshatr 👋',
        description: 'Aarav, let\'s take a 30-second tour of your 30-day journey.',
        icon: Icons.waving_hand_rounded,
      ),
      TutorialStep(
        key: studentController.currentMissionCardKey,
        icon: Icons.flag_outlined,
        title: 'Your Current Mission',
        description: 'See what you\'re working on right now, and jump back in anytime.',
      ),
      ...navSteps,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final isAlumni = controller.persona == Persona.alumni;
    final tabs = [
      isAlumni ? const AlumniHomeView() : const StudentHomeView(),
      const JourneyView(),
      const ExploreView(),
      const OpportunitiesView(),
      isAlumni ? const AlumniProfileView() : const StudentProfileView(),
    ];

    return Stack(
      children: [
        Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            // Top inset is intentionally NOT applied here: every tab wraps
            // itself in its own SafeArea already, except Student Home,
            // which bleeds its hero header behind the status bar on
            // purpose and insets its own content manually.
            top: false,
            bottom: false,
            child: Obx(
              () => IndexedStack(
                index: controller.currentIndex.value,
                children: tabs,
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
            top: false,
            minimum: const EdgeInsets.only(bottom: 8),
            child: Obx(
              () => AppBottomNavBar(
                currentIndex: controller.currentIndex.value,
                onTap: controller.changeTab,
                itemKeys: controller.navItemKeys,
              ),
            ),
          ),
        ),
        Obx(
          () => controller.showTutorial.value
              ? TutorialOverlay(
                  steps: _tourSteps(isAlumni),
                  onFinished: controller.dismissTutorial,
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }
}
