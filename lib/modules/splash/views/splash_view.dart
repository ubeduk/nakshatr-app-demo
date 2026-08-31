import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../controllers/splash_controller.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashTop,

      body: Stack(
        children: [

          // =====================================================
          // BACKGROUND
          // =====================================================

          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColors.splashTop,
                    AppColors.splashMiddle,
                    AppColors.splashBottom,
                  ],
                ),
              ),
            ),
          ),

          // =====================================================
          // BACKGROUND GLOW
          // =====================================================

          Positioned(
            top: MediaQuery.of(context).size.height * 0.25,
            left: MediaQuery.of(context).size.width * 0.5 - 150,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.20),
                    blurRadius: 150,
                    spreadRadius: 30,
                  ),
                ],
              ),
            ),
          ),

          // =====================================================
          // CONSTELLATION
          // =====================================================

          const Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(
                painter: ConstellationPainter(),
              ),
            ),
          ),

          // =====================================================
          // CONTENT
          // =====================================================

          SafeArea(
            child: Column(
              children: [

                const Spacer(
                  flex: 3,
                ),

                // -------------------------------------------------
                // LOGO
                // -------------------------------------------------

                Obx(
                      () => AnimatedOpacity(
                    opacity: controller.progress.value > 0.05
                        ? 1
                        : 0,
                    duration:
                    const Duration(milliseconds: 600),

                    child: TweenAnimationBuilder<double>(
                      tween: Tween(
                        begin: 0.85,
                        end: 1.0,
                      ),
                      duration:
                      const Duration(milliseconds: 1000),
                      curve: Curves.easeOutBack,

                      builder:
                          (context, scale, child) {
                        return Transform.scale(
                          scale: scale,
                          child: child,
                        );
                      },

                      child: Image.asset(
                        'assets/images/nakshatrmain logo.png',
                        width: 260,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),


                const Spacer(
                  flex: 3,
                ),

                // =================================================
                // RADAR
                // =================================================

                const SizedBox(
                  height: 85,
                  child: Center(
                    child: RadarAnimation(),
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                // =================================================
                // LOADING TEXT
                // =================================================

                Obx(
                      () => Text(
                    controller.isLoading.value
                        ? 'Loading your journey...'
                        : 'Ready',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                    ),
                  ),
                ),

                const SizedBox(
                  height: 18,
                ),

                // =================================================
                // PROGRESS
                // =================================================

                Padding(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 48,
                  ),
                  child: Obx(
                        () => ClipRRect(
                      borderRadius:
                      BorderRadius.circular(100),

                      child: Container(
                        height: 5,
                        color:
                        Colors.white.withValues(alpha: 0.15),

                        child: FractionallySizedBox(
                          alignment:
                          Alignment.centerLeft,

                          widthFactor:
                          controller.progress.value,

                          child: Container(
                            decoration:
                            const BoxDecoration(
                              gradient:
                              LinearGradient(
                                colors: [
                                  AppColors.primary,
                                  Color(0xFF22A7FF),
                                  Colors.white,
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 50,
                ),

                const Spacer(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
class ConstellationPainter extends CustomPainter {
  const ConstellationPainter();

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    final linePaint = Paint()
      ..color = const Color(0xFF0E93FB)
          .withValues(alpha: 0.14)
      ..strokeWidth = 0.8;

    final dotPaint = Paint()
      ..color = const Color(0xFF0E93FB)
          .withValues(alpha: 0.6);

    final points = [
      Offset(size.width * 0.10, size.height * 0.16),
      Offset(size.width * 0.27, size.height * 0.11),
      Offset(size.width * 0.40, size.height * 0.19),
      Offset(size.width * 0.63, size.height * 0.13),
      Offset(size.width * 0.78, size.height * 0.21),
      Offset(size.width * 0.91, size.height * 0.11),
    ];

    for (int i = 0; i < points.length - 1; i++) {
      canvas.drawLine(
        points[i],
        points[i + 1],
        linePaint,
      );
    }

    for (final point in points) {
      canvas.drawCircle(
        point,
        1.5,
        dotPaint,
      );
    }

    final stars = [
      Offset(size.width * .17, size.height * .32),
      Offset(size.width * .82, size.height * .36),
      Offset(size.width * .31, size.height * .27),
      Offset(size.width * .72, size.height * .29),
      Offset(size.width * .50, size.height * .08),
    ];

    for (final star in stars) {
      canvas.drawCircle(
        star,
        1.1,
        dotPaint,
      );
    }
  }

  @override
  bool shouldRepaint(
      covariant CustomPainter oldDelegate,
      ) {
    return false;
  }
}
class RadarAnimation extends StatefulWidget {
  const RadarAnimation({
    super.key,
  });

  @override
  State<RadarAnimation> createState() =>
      _RadarAnimationState();
}

class _RadarAnimationState
    extends State<RadarAnimation>
    with SingleTickerProviderStateMixin {

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(
        milliseconds: 1800,
      ),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return CustomPaint(
          size: const Size(
            280,
            90,
          ),
          painter: RadarPainter(
            progress: controller.value,
          ),
        );
      },
    );
  }
}
class RadarPainter extends CustomPainter {
  final double progress;

  RadarPainter({
    required this.progress,
  });

  @override
  void paint(
      Canvas canvas,
      Size size,
      ) {
    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final maxRadius = size.width * 0.42;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    // Radar rings
    for (int i = 1; i <= 4; i++) {
      final radius =
          maxRadius * (i / 4);

      paint.color =
          const Color(0xFF0E93FB)
              .withValues(alpha: 0.20);

      canvas.drawOval(
        Rect.fromCenter(
          center: center,
          width: radius * 2,
          height: radius * .35,
        ),
        paint,
      );
    }

    // Pulse
    final pulse =
        maxRadius * progress;

    paint.color =
        const Color(0xFF22A7FF)
            .withValues(
          alpha: 1 - progress,
        );

    canvas.drawOval(
      Rect.fromCenter(
        center: center,
        width: pulse * 2,
        height: pulse * .35,
      ),
      paint,
    );

    // Center glow
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFF22A7FF)
              .withValues(alpha: .9),
          Colors.transparent,
        ],
      ).createShader(
        Rect.fromCircle(
          center: center,
          radius: 25,
        ),
      );

    canvas.drawCircle(
      center,
      25,
      glowPaint,
    );

    canvas.drawCircle(
      center,
      4,
      Paint()
        ..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(
      covariant RadarPainter oldDelegate,
      ) {
    return oldDelegate.progress != progress;
  }
}