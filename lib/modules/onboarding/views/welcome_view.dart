import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nakshatr/app/routes/app_routes.dart';

import '../../../app/theme/app_colors.dart';
import '../controllers/onboarding_controller.dart';

class WelcomeView extends GetView<WelcomeController> {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final topPadding = MediaQuery.of(context).padding.top;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),

      body: Stack(
        children: [

          // =====================================================
          // BACKGROUND
          // =====================================================

          Positioned.fill(
            child: Container(
              color: const Color(0xFFF8FAFF),
            ),
          ),

          // =====================================================
          // SOFT BLUE CURVED BACKGROUND
          // =====================================================

          // Positioned(
          //   top: -size.height * 0.08,
          //   right: -size.width * 0.48,
          //   child: Container(
          //     width: size.width * 1.05,
          //     height: size.height * 0.65,
          //
          //     decoration: BoxDecoration(
          //       color: const Color(0xFFE7F2FF),
          //       borderRadius: BorderRadius.only(
          //         bottomLeft: Radius.circular(
          //           size.width * 0.85,
          //         ),
          //       ),
          //     ),
          //   ),
          // ),

          // =====================================================
          // SECOND LIGHT BLUE CURVE
          // =====================================================

          // Positioned(
          //   top: size.height * 0.04,
          //   right: -size.width * 0.38,
          //   child: Container(
          //     width: size.width * 0.85,
          //     height: size.height * 0.58,
          //
          //     decoration: BoxDecoration(
          //       color: const Color(0xFFDCEBFF)
          //           .withOpacity(0.55),
          //
          //       borderRadius: BorderRadius.only(
          //         bottomLeft: Radius.circular(
          //           size.width * 0.75,
          //         ),
          //       ),
          //     ),
          //   ),
          // ),

          // =====================================================
          // DRONE + MOUNTAIN IMAGE
          // =====================================================
          //
          // IMPORTANT:
          // Image starts lower so it does NOT cover the text.
          //

          Positioned(
            left: 0,
            right: 0,

            top: size.height * 0.29,
            bottom: 0,

            child: Image.asset(
              'assets/images/nakshatr_welcome_drone.png',

              width: double.infinity,
              height: double.infinity,

              fit: BoxFit.cover,

              alignment: Alignment.topCenter,
            ),
          ),

          // =====================================================
          // WHITE FADE BETWEEN TEXT AND IMAGE
          // =====================================================

          Positioned(
            left: 0,
            right: 0,

            top: size.height * 0.27,
            height: size.height * 0.25,

            child: IgnorePointer(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,

                    colors: [
                      Color(0xFFF8FAFF),
                      Color(0xEEF8FAFF),
                      Color(0x99F8FAFF),
                      Color(0x00F8FAFF),
                    ],

                    stops: [
                      0.0,
                      0.30,
                      0.65,
                      1.0,
                    ],
                  ),
                ),
              ),
            ),
          ),

          // =====================================================
          // TOP SKIP
          // =====================================================

          Positioned(
            top: topPadding + 18,
            right: 28,

            child: GestureDetector(
              onTap: controller.skip,

              behavior: HitTestBehavior.opaque,

              child: const Padding(
                padding: EdgeInsets.all(8),

                child: Text(
                  'SKIP',

                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),

          // =====================================================
          // WELCOME TITLE
          // =====================================================

          Positioned(
            top: size.height * 0.125,
            left: 32,
            right: 30,

            child: const Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Text(
                  'Welcome to',

                  style: TextStyle(
                    color: Color(0xFF071A3A),
                    fontSize: 34,
                    height: 1.05,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.7,
                  ),
                ),

                SizedBox(height: 2),

                Text(
                  'Nakshatr',

                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: 43,
                    height: 1.03,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -1.4,
                  ),
                ),
              ],
            ),
          ),

          // =====================================================
          // BLUE LINE + DOTS
          // =====================================================

          Positioned(
            top: size.height * 0.255,
            left: 32,

            child: Row(
              children: [

                Container(
                  width: 68,
                  height: 5,

                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                ),

                const SizedBox(width: 13),

                ...List.generate(
                  3,
                      (index) => Container(
                    width: 7,
                    height: 7,

                    margin:
                    const EdgeInsets.only(
                      right: 6,
                    ),

                    decoration:
                    const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF9FC7F8),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // =====================================================
          // DESCRIPTION
          // =====================================================
          //
          // Kept completely above the drone.
          //

          Positioned(
            top: size.height * 0.305,
            left: 32,
            right: 28,

            child: const Text(
              'India’s premium platform for\n'
                  'Drone Technology students\n'
                  ,

              style: TextStyle(
                color: Color(0xFF182945),
                fontSize: 17,
                height: 1.65,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),

          // =====================================================
          // CTA
          // =====================================================

          Positioned(
            left: 24,
            right: 24,
            bottom: bottomPadding + size.height * 0.075,
            height: 60,

            child: Material(
              color: Colors.transparent,

              child: InkWell(
                onTap: () {
                  Get.toNamed(AppRoutes.onboarding);
                },

                borderRadius: BorderRadius.circular(32),

                child: Ink(
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(32),

                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.25),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),

                  child: Row(
                    children: [
                      const Spacer(),

                      const Text(
                        "Let’s Get Started",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      const Spacer(),

                      const Padding(
                        padding: EdgeInsets.only(right: 22),

                        child: Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 36,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // =====================================================
          // PAGE INDICATOR
          // =====================================================

          // Positioned(
          //   left: 0,
          //   right: 0,
          //
          //   bottom:
          //   bottomPadding + 18,
          //
          //   child: Obx(
          //         () => Row(
          //       mainAxisAlignment:
          //       MainAxisAlignment.center,
          //
          //       children: List.generate(
          //         controller.totalPages,
          //             (index) {
          //
          //           final isActive =
          //               controller
          //                   .currentPage
          //                   .value ==
          //                   index;
          //
          //           return AnimatedContainer(
          //             duration:
          //             const Duration(
          //               milliseconds: 250,
          //             ),
          //
          //             margin:
          //             const EdgeInsets
          //                 .symmetric(
          //               horizontal: 5,
          //             ),
          //
          //             width:
          //             isActive ? 18 : 9,
          //
          //             height: 9,
          //
          //             decoration:
          //             BoxDecoration(
          //               shape: BoxShape.circle,
          //
          //               color: isActive
          //                   ? AppColors.primary
          //                   : const Color(
          //                 0xFFD1DAE7,
          //               ),
          //             ),
          //           );
          //         },
          //       ),
          //     ),
          //   ),
          // ),
        ],
      ),
    );
  }
}