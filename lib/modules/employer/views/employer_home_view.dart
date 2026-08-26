import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/repositories/demo_repository.dart';
import '../../../widgets/avatar_stack.dart';
import '../../../widgets/eyebrow_label.dart';
import '../../../widgets/fade_slide_in.dart';
import '../../../widgets/tutorial/tutorial_overlay.dart';
import '../../../widgets/tutorial/tutorial_step.dart';
import '../../../widgets/verified_badge.dart';
import '../controllers/employer_home_controller.dart';

class EmployerHomeView extends GetView<EmployerHomeController> {
  const EmployerHomeView({super.key});

  List<TutorialStep> _tourSteps() => [
        const TutorialStep(
          title: 'Welcome, AeroField Robotics 👋',
          description: 'Here\'s how to find verified talent.',
          icon: Icons.waving_hand_rounded,
        ),
        TutorialStep(
          key: controller.discoverCardKey,
          icon: Icons.travel_explore_rounded,
          title: 'Discover Verified Talent',
          description: 'Browse learners who\'ve consented to share their verified work.',
        ),
        TutorialStep(
          key: controller.myOpportunitiesKey,
          icon: Icons.work_outline_rounded,
          title: 'My Opportunities',
          description: 'Track your active internship and competition listings.',
        ),
        TutorialStep(
          key: controller.invitationsKey,
          icon: Icons.mail_outline_rounded,
          title: 'Invitations',
          description: 'See how many learners you\'ve invited to apply.',
        ),
        TutorialStep(
          key: controller.recommendedTalentKey,
          icon: Icons.person_search_rounded,
          title: 'Recommended Talent',
          description: 'Learners matching your opportunities appear here once they\'re visible.',
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildScaffold(),
        Obx(
          () => controller.showTutorial.value
              ? TutorialOverlay(steps: _tourSteps(), onFinished: controller.dismissTutorial)
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildScaffold() {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            FadeSlideIn(
              index: 0,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          controller.org.name,
                          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                        ),
                        Text(
                          controller.org.sector,
                          style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: controller.replayTutorial,
                    icon: const Icon(Icons.help_outline_rounded, color: AppColors.textPrimary),
                    tooltip: 'Take a tour',
                  ),
                  const VerifiedBadge(label: 'Verified Employer'),
                ],
              ),
            ),
            const SizedBox(height: 22),
            FadeSlideIn(
              index: 1,
              child: InkWell(
                key: controller.discoverCardKey,
                onTap: controller.openTalentDiscovery,
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [AppColors.success, Color(0xFF0F8A3F)]),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.travel_explore_rounded, color: AppColors.white, size: 28),
                      const SizedBox(height: 12),
                      const Text(
                        'Discover Verified Talent',
                        style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppColors.white),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Find skilled learners with proven work',
                        style: TextStyle(fontSize: 12.5, color: Colors.white70),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: controller.openTalentDiscovery,
                          style: OutlinedButton.styleFrom(
                            backgroundColor: AppColors.white,
                            foregroundColor: AppColors.success,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            side: BorderSide.none,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text('Browse Talent', style: TextStyle(fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 22),
            FadeSlideIn(
              index: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EyebrowLabel('MY OPPORTUNITIES', action: 'View all', onActionTap: controller.viewOpportunities),
                  const SizedBox(height: 10),
                  InkWell(
                    key: controller.myOpportunitiesKey,
                    onTap: controller.viewOpportunities,
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.indicatorInactive),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.work_outline_rounded, color: AppColors.secondary),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              '${controller.activeOpportunityCount} Active',
                              style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            FadeSlideIn(
              index: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const EyebrowLabel('INVITATIONS'),
                  const SizedBox(height: 10),
                  Container(
                    key: controller.invitationsKey,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.indicatorInactive),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.mail_outline_rounded, color: AppColors.secondary),
                        const SizedBox(width: 12),
                        Obx(
                          () => Text(
                            '${controller.demoState.invitationsSent.value} Sent',
                            style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            FadeSlideIn(
              index: 4,
              child: Column(
                key: controller.recommendedTalentKey,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const EyebrowLabel('RECOMMENDED VERIFIED TALENT'),
                  const SizedBox(height: 10),
                  Obx(
                    () => controller.demoState.recruiterVisibility.value
                        ? InkWell(
                            onTap: controller.openAarav,
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: AppColors.indicatorInactive),
                              ),
                              child: Row(
                                children: [
                                  InitialsAvatar(initials: DemoRepository.aarav.initials, size: 44),
                                  const SizedBox(width: 12),
                                  const Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Aarav P.', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                                        Text(
                                          'System Diagnosis · Independent',
                                          style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const Icon(Icons.chevron_right_rounded, color: AppColors.textSecondary),
                                ],
                              ),
                            ),
                          )
                        : Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.lockedBackground,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Text(
                              'No learners are currently open to discovery. Talent appears here once '
                              'they turn Recruiter Visibility on from their profile.',
                              style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary, height: 1.5),
                            ),
                          ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Privacy note: only verified, consenting learners appear in discovery. Contact '
                    'details are never shared directly.',
                    style: TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            FadeSlideIn(
              index: 5,
              child: Center(
                child: TextButton.icon(
                  onPressed: controller.switchPersona,
                  icon: const Icon(Icons.swap_horiz_rounded, size: 18, color: AppColors.textSecondary),
                  label: const Text(
                    'Switch Persona',
                    style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
