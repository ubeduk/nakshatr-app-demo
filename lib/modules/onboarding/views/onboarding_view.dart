import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nakshatr/modules/onboarding/controllers/onboarding_controller1.dart';

import '../../../app/theme/app_colors.dart';
import '../controllers/onboarding_controller.dart';

class OnboardingView extends GetView<OnboardingController> {
  const OnboardingView({super.key});

  // ============================================================
  // ONBOARDING DATA
  // ============================================================

  static const List<OnboardingData> pages = [
    OnboardingData(
      number: '01',
      title: 'Verified Learning',
      highlightedTitle: 'That Matters',
      description:
      'Complete real-world missions,\n'
          'submit evidence and get verified\n'
          'by authorized instructors.',
      image:
      'assets/images/nakshatr_verified_learning.png',
    ),

    OnboardingData(
      number: '02',
      title: 'Connect, Collaborate',
      highlightedTitle: '& Grow Together',
      description:
      'Work with teams, explore innovations\n'
          'and build your future in the drone\n'
          'community.',
      image:
      'assets/images/nakshatr_connect_grow.png',
    ),

    OnboardingData(
      number: '03',
      title: 'Your Journey',
      highlightedTitle: 'Beyond The Course',
      description:
      'From classroom to career,\n'
          'your verified achievements\n'
          'stay with you forever.',
      image:
      'assets/images/nakshatr_journey.png',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: PageView.builder(
          controller: controller.pageController,

          itemCount: pages.length,

          onPageChanged: controller.onPageChanged,

          physics: const BouncingScrollPhysics(),

          itemBuilder: (context, index) {
            return OnboardingScreen(
              data: pages[index],
            );
          },
        ),
      ),
    );
  }
}

// ===============================================================
// ONBOARDING DATA MODEL
// ===============================================================

class OnboardingData {
  final String number;
  final String title;
  final String highlightedTitle;
  final String description;
  final String image;

  const OnboardingData({
    required this.number,
    required this.title,
    required this.highlightedTitle,
    required this.description,
    required this.image,
  });
}

// ===============================================================
// SINGLE ONBOARDING SCREEN
// ===============================================================

class OnboardingScreen extends GetView<OnboardingController> {
  final OnboardingData data;

  const OnboardingScreen({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final bottomPadding =
        MediaQuery.of(context).padding.bottom;

    return Stack(
      children: [

        // ========================================================
        // BACKGROUND
        // ========================================================

        Positioned.fill(
          child: Container(
            color: AppColors.background,
          ),
        ),

        // ========================================================
        // LARGE LIGHT BLUE CURVE
        // ========================================================

        Positioned(
          right: -size.width * 0.55,
          bottom: size.height * 0.05,

          width: size.width * 1.15,
          height: size.height * 0.68,

          child: IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFEAF4FF),

                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(
                    size.width * 0.80,
                  ),

                  bottomLeft: Radius.circular(
                    size.width * 0.80,
                  ),
                ),
              ),
            ),
          ),
        ),

        // ========================================================
        // SECOND BLUE CURVE
        // ========================================================

        Positioned(
          right: -size.width * 0.30,
          bottom: size.height * 0.16,

          width: size.width * 0.72,
          height: size.height * 0.48,

          child: IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFDCEBFF)
                    .withValues(alpha: 0.65),

                borderRadius:
                BorderRadius.circular(
                  size.width,
                ),
              ),
            ),
          ),
        ),

        // ========================================================
        // TOP DECORATIVE DOTS
        // ========================================================

        Positioned(
          top: size.height * 0.055,
          right: 24,

          child: const _DotGrid(),
        ),

        // ========================================================
        // SKIP
        // ========================================================

        Positioned(
          top: 8,
          right: 20,

          child: GestureDetector(
            onTap: controller.skip,

            behavior: HitTestBehavior.opaque,

            child: const Padding(
              padding: EdgeInsets.all(10),

              child: Text(
                'SKIP',

                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),

        // ========================================================
        // NUMBER
        // ========================================================

        Positioned(
          top: size.height * 0.115,
          left: 32,

          child: Text(
            data.number,

            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 27,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.5,
            ),
          ),
        ),

        // ========================================================
        // BLUE VERTICAL LINE
        // ========================================================

        Positioned(
          top: size.height * 0.165,
          left: 32,

          child: Container(
            width: 4,
            height: 28,

            decoration: BoxDecoration(
              color: AppColors.primary,

              borderRadius:
              BorderRadius.circular(20),
            ),
          ),
        ),

        // ========================================================
        // TITLE
        // ========================================================

        Positioned(
          top: size.height * 0.205,
          left: 32,
          right: 30,

          child: Text.rich(
            TextSpan(
              children: [

                TextSpan(
                  text: data.title,

                  style: const TextStyle(
                    color: AppColors.navy,

                    fontSize: 29,

                    height: 1.12,

                    fontWeight:
                    FontWeight.w700,

                    letterSpacing: -0.7,
                  ),
                ),

                const TextSpan(
                  text: '\n',
                ),

                TextSpan(
                  text: data.highlightedTitle,

                  style: const TextStyle(
                    color: AppColors.primary,

                    fontSize: 29,

                    height: 1.12,

                    fontWeight:
                    FontWeight.w700,

                    letterSpacing: -0.7,
                  ),
                ),
              ],
            ),
          ),
        ),

        // ========================================================
        // DESCRIPTION
        // ========================================================

        Positioned(
          top: size.height * 0.315,
          left: 32,
          right: 28,

          child: Text(
            data.description,

            style: const TextStyle(
              color: Color(0xFF182945),

              fontSize: 15,

              height: 1.65,

              fontWeight:
              FontWeight.w400,
            ),
          ),
        ),

        // ========================================================
        // MAIN IMAGE
        // ========================================================

        Positioned(
          left: 12,
          right: 12,

          bottom: size.height * 0.10,

          height: size.height * 0.46,

          child: Image.asset(
            data.image,

            fit: BoxFit.contain,

            alignment: Alignment.center,
          ),
        ),

        // ========================================================
        // IMAGE FADE
        // ========================================================

        Positioned(
          left: 0,
          right: 0,

          bottom: size.height * 0.075,

          height: size.height * 0.17,

          child: IgnorePointer(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,

                  colors: [
                    Color(0x00F8FAFF),
                    Color(0xB8F8FAFF),
                    Color(0xFFF8FAFF),
                  ],
                ),
              ),
            ),
          ),
        ),

        // ========================================================
        // NEXT BUTTON
        // ========================================================

        Positioned(
          right: 26,

          bottom: bottomPadding + 28,

          child: GestureDetector(
            onTap: controller.nextPage,

            child: Container(
              width: 54,
              height: 54,

              decoration: BoxDecoration(
                color: Colors.white,

                shape: BoxShape.circle,

                border: Border.all(
                  color: AppColors.primary,
                  width: 1.5,
                ),

                boxShadow: [
                  BoxShadow(
                    color: Colors.black
                        .withValues(alpha: 0.05),

                    blurRadius: 10,

                    offset:
                    const Offset(0, 4),
                  ),
                ],
              ),

              child: const Icon(
                Icons.arrow_forward_rounded,

                color: AppColors.primary,

                size: 27,
              ),
            ),
          ),
        ),

        // ========================================================
        // PAGE INDICATORS
        // ========================================================

        Positioned(
          left: 0,
          right: 0,

          bottom: bottomPadding + 50,

          child: Obx(
                () {
              return Row(
                mainAxisAlignment:
                MainAxisAlignment.center,

                children: List.generate(
                  controller.totalPages,

                      (index) {
                    final active =
                        controller.currentPage.value ==
                            index;

                    return AnimatedContainer(
                      duration:
                      const Duration(
                        milliseconds: 250,
                      ),

                      margin:
                      const EdgeInsets.symmetric(
                        horizontal: 5,
                      ),

                      width: active ? 22 : 8,

                      height: 8,

                      decoration:
                      BoxDecoration(
                        color: active
                            ? AppColors.primary
                            : AppColors
                            .indicatorInactive,

                        borderRadius:
                        BorderRadius.circular(
                          20,
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

// ===============================================================
// DOT GRID
// ===============================================================

class _DotGrid extends StatelessWidget {
  const _DotGrid();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 62,
      height: 62,

      child: GridView.builder(
        padding: EdgeInsets.zero,

        physics:
        const NeverScrollableScrollPhysics(),

        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,

          mainAxisSpacing: 9,

          crossAxisSpacing: 9,
        ),

        itemCount: 16,

        itemBuilder: (context, index) {
          return Container(
            width: 5,
            height: 5,

            decoration:
            const BoxDecoration(
              color: Color(0xFFC9DDF6),

              shape: BoxShape.circle,
            ),
          );
        },
      ),
    );
  }
}