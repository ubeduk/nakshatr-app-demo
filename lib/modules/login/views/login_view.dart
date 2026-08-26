import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final bottomPadding = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppColors.background,

      resizeToAvoidBottomInset: true,

      body: SafeArea(
        child: Stack(
          children: [
            // =====================================================
            // BACKGROUND
            // =====================================================
            Positioned.fill(child: Container(color: AppColors.background)),

            // =====================================================
            // TOP RIGHT BLUE RADAR
            // =====================================================
            Positioned(
              top: -size.width * 0.20,
              right: -size.width * 0.22,
              child: SizedBox(
                width: size.width * 0.75,
                height: size.width * 0.75,
                child: CustomPaint(painter: RadarPainter()),
              ),
            ),

            // =====================================================
            // MOUNTAIN BACKGROUND
            // =====================================================
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: size.height * 0.25,

              child: IgnorePointer(
                child: Image.asset(
                  'assets/images/nakshatr_login_drone.png',

                  fit: BoxFit.cover,

                  alignment: Alignment.bottomCenter,
                ),
              ),
            ),

            // =====================================================
            // MAIN CONTENT
            // =====================================================
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),

              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 28,
                bottom: bottomPadding + 30,
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // =================================================
                  // HEADER
                  // =================================================
                  _buildHeader(),

                  const SizedBox(height: 28),

                  // =================================================
                  // DRONE
                  // =================================================

                  // _buildDrone(),
                  const SizedBox(height: 20),

                  // =================================================
                  // EMAIL
                  // =================================================
                  _buildEmailField(),

                  const SizedBox(height: 22),

                  // =================================================
                  // PASSWORD
                  // =================================================

                  // _buildPasswordField(),
                  const SizedBox(height: 26),

                  // =================================================
                  // LOGIN
                  // =================================================
                  _buildLoginButton(),

                  const SizedBox(height: 28),

                  // =================================================
                  // OR
                  // =================================================

                  // _buildOrDivider(),
                  const SizedBox(height: 22),

                  // =================================================
                  // SOCIAL LOGIN
                  // =================================================

                  // _buildSocialButtons(),
                  const SizedBox(height: 25),

                  // =================================================
                  // SIGN UP
                  // =================================================

                  // _buildSignUp(),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =============================================================
  // HEADER
  // =============================================================

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        const SizedBox(height: 8),

        RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: 'Welcome Back\n',
                style: TextStyle(
                  color: AppColors.navy,
                  fontSize: 34,
                  height: 1.15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1,
                ),
              ),

              TextSpan(
                text: 'to Nakshatr',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 34,
                  height: 1.15,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        // BLUE LINE + DOTS
        Row(
          children: [
            Container(
              width: 62,
              height: 6,

              decoration: BoxDecoration(
                color: AppColors.primary,

                borderRadius: BorderRadius.circular(20),
              ),
            ),

            const SizedBox(width: 12),

            ...List.generate(3, (index) {
              return Container(
                width: 7,
                height: 7,

                margin: const EdgeInsets.only(right: 8),

                decoration: const BoxDecoration(
                  color: Color(0xFF9FC7F8),
                  shape: BoxShape.circle,
                ),
              );
            }),
          ],
        ),

        const SizedBox(height: 22),

        const Text(
          'Login to continue your learning\n'
          'journey and achieve more.',

          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 17,
            height: 1.55,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }

  // =============================================================
  // DRONE
  // =============================================================

  // Widget _buildDrone() {
  //   return SizedBox(
  //     height: 145,
  //     width: double.infinity,
  //
  //     child: Image.asset(
  //       'assets/images/nakshatr_login_drone.png',
  //
  //       fit: BoxFit.contain,
  //
  //       alignment: Alignment.centerRight,
  //     ),
  //   );
  // }

  // =============================================================
  // EMAIL
  // =============================================================

  Widget _buildEmailField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        const Text(
          'Mobile Number',

          style: TextStyle(
            color: AppColors.navy,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 9),

        TextField(
          controller: controller.mobileController,

          focusNode: controller.mobileFocusNode,

          keyboardType: TextInputType.phone,

          textInputAction: TextInputAction.next,

          decoration: _inputDecoration(
            hintText: 'Enter your Number',

            prefixIcon: Icons.mail_outline_rounded,
          ),
        ),
      ],
    );
  }

  // =============================================================
  // PASSWORD
  // =============================================================

  // =============================================================
  // INPUT DECORATION
  // =============================================================

  InputDecoration _inputDecoration({
    required String hintText,
    required IconData prefixIcon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,

      hintStyle: const TextStyle(color: Color(0xFF9AA4B5), fontSize: 15),

      prefixIcon: Icon(prefixIcon, color: const Color(0xFF8D98AA), size: 24),

      suffixIcon: suffixIcon,

      filled: true,

      fillColor: Colors.white.withValues(alpha: 0.78),

      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 19),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),

        borderSide: const BorderSide(color: Color(0xFFD8DFEA), width: 1.2),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),

        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
    );
  }

  // =============================================================
  // LOGIN BUTTON
  // =============================================================

  Widget _buildLoginButton() {
    return Obx(
      () => SizedBox(
        width: double.infinity,
        height: 62,

        child: Material(
          color: Colors.transparent,

          child: InkWell(
            onTap: controller.isLoading.value ? null : controller.sendOtp,

            borderRadius: BorderRadius.circular(20),

            child: Ink(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [AppColors.secondary, AppColors.primary],
                ),

                borderRadius: BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.25),

                    blurRadius: 18,

                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Row(
                children: [
                  const Spacer(),

                  if (controller.isLoading.value)
                    const SizedBox(
                      width: 24,
                      height: 24,

                      child: CircularProgressIndicator(
                        color: Colors.white,
                        strokeWidth: 2.5,
                      ),
                    )
                  else
                    const Text(
                      'Login',

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                  const Spacer(),

                  const Padding(
                    padding: EdgeInsets.only(right: 20),

                    child: Icon(
                      Icons.arrow_forward_rounded,
                      color: Colors.white,
                      size: 34,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // =============================================================
  // OR DIVIDER
  // =============================================================

  // =============================================================
  // SOCIAL BUTTONS
  // =============================================================

  // =============================================================
  // SIGN UP
  // =============================================================
}

// ===============================================================
// RADAR PAINTER
// ===============================================================

class RadarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = AppColors.primary.withValues(alpha: 0.08);

    for (int i = 1; i <= 5; i++) {
      canvas.drawCircle(center, size.width * 0.10 * i, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
