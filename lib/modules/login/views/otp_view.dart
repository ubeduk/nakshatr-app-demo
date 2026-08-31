import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nakshatr/modules/login/bindings/otp_controller.dart';

import '../../../app/theme/app_colors.dart';
// import '../controllers/otp_controller.dart';

class OtpView extends GetView<OtpController> {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final bottomPadding =
        MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: AppColors.background,

      resizeToAvoidBottomInset: true,

      body: SafeArea(
        child: Stack(
          children: [

            // =====================================================
            // BACKGROUND
            // =====================================================

            Positioned.fill(
              child: Container(
                color: AppColors.background,
              ),
            ),

            // =====================================================
            // TOP RIGHT DECORATION
            // =====================================================

            Positioned(
              top: -100,
              right: -100,

              child: Container(
                width: 300,
                height: 300,

                decoration: BoxDecoration(
                  color: AppColors.lightBlue,
                  shape: BoxShape.circle,
                ),
              ),
            ),

            // =====================================================
            // CONTENT
            // =====================================================

            SingleChildScrollView(
              physics:
              const BouncingScrollPhysics(),

              padding: EdgeInsets.fromLTRB(
                24,
                25,
                24,
                bottomPadding + 30,
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  // =================================================
                  // BACK BUTTON
                  // =================================================

                  GestureDetector(
                    onTap: controller.changeNumber,

                    child: Container(
                      width: 46,
                      height: 46,

                      decoration: BoxDecoration(
                        color: Colors.white,

                        shape: BoxShape.circle,

                        border: Border.all(
                          color:
                          const Color(0xFFDCE3EE),
                        ),
                      ),

                      child: const Icon(
                        Icons
                            .arrow_back_rounded,

                        color:
                        AppColors.navy,

                        size: 24,
                      ),
                    ),
                  ),

                  const SizedBox(height: 42),

                  // =================================================
                  // TITLE
                  // =================================================

                  const Text(
                    'Verify Your',

                    style: TextStyle(
                      color: AppColors.navy,
                      fontSize: 34,
                      fontWeight:
                      FontWeight.w700,
                      letterSpacing: -1,
                    ),
                  ),

                  const Text(
                    'Mobile Number',

                    style: TextStyle(
                      color: AppColors.primary,
                      fontSize: 34,
                      fontWeight:
                      FontWeight.w700,
                      letterSpacing: -1,
                    ),
                  ),

                  const SizedBox(height: 18),

                  // =================================================
                  // BLUE INDICATOR
                  // =================================================

                  Row(
                    children: [

                      Container(
                        width: 62,
                        height: 6,

                        decoration:
                        BoxDecoration(
                          color:
                          AppColors.primary,

                          borderRadius:
                          BorderRadius.circular(
                            20,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      ...List.generate(
                        3,
                            (index) {
                          return Container(
                            width: 7,
                            height: 7,

                            margin:
                            const EdgeInsets
                                .only(
                              right: 8,
                            ),

                            decoration:
                            const BoxDecoration(
                              color:
                              Color(0xFF9FC7F8),

                              shape:
                              BoxShape.circle,
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // =================================================
                  // DESCRIPTION
                  // =================================================

                  const Text(
                    'We have sent a 6-digit verification\n'
                        'code to your mobile number.',

                    style: TextStyle(
                      color:
                      AppColors.textPrimary,

                      fontSize: 17,

                      height: 1.55,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // =================================================
                  // MOBILE NUMBER
                  // =================================================

                  Text(
                    _maskedNumber(
                      controller.mobileNumber,
                    ),

                    style: const TextStyle(
                      color: AppColors.navy,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 42),

                  // =================================================
                  // OTP LABEL
                  // =================================================

                  const Text(
                    'Enter OTP',

                    style: TextStyle(
                      color: AppColors.navy,

                      fontSize: 16,

                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // =================================================
                  // OTP INPUT
                  // =================================================

                  _buildOtpInput(),

                  const SizedBox(height: 28),

                  // =================================================
                  // VERIFY BUTTON
                  // =================================================

                  _buildVerifyButton(),

                  const SizedBox(height: 26),

                  // =================================================
                  // RESEND
                  // =================================================

                  _buildResend(),

                  const SizedBox(height: 50),

                  // =================================================
                  // SECURITY MESSAGE
                  // =================================================

                  Center(
                    child: Row(
                      mainAxisAlignment:
                      MainAxisAlignment.center,

                      children: const [

                        Icon(
                          Icons
                              .verified_user_outlined,

                          color:
                          AppColors.primary,

                          size: 18,
                        ),

                        SizedBox(width: 7),

                        Text(
                          'Your verification is secure',

                          style: TextStyle(
                            color:
                            AppColors
                                .textSecondary,

                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(
                    height: size.height * 0.08,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =============================================================
  // OTP INPUT
  // =============================================================

  Widget _buildOtpInput() {
    return Container(
      height: 68,

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(18),

        border: Border.all(
          color:
          const Color(0xFFD8DFEA),

          width: 1.2,
        ),
      ),

      child: TextField(
        controller:
        controller.otpController,

        focusNode:
        controller.otpFocusNode,

        keyboardType:
        TextInputType.number,

        textInputAction:
        TextInputAction.done,

        maxLength: 6,

        textAlign: TextAlign.center,

        onSubmitted: (_) {
          controller.verifyOtp();
        },

        style: const TextStyle(
          color: AppColors.navy,

          fontSize: 25,

          fontWeight:
          FontWeight.w700,

          letterSpacing: 12,
        ),

        decoration:
        const InputDecoration(
          hintText: '• • • • • •',

          hintStyle: TextStyle(
            color: Color(0xFFB8C2D1),

            fontSize: 22,

            letterSpacing: 7,
          ),

          counterText: '',

          border: InputBorder.none,

          contentPadding:
          EdgeInsets.symmetric(
            vertical: 18,
          ),
        ),
      ),
    );
  }

  // =============================================================
  // VERIFY BUTTON
  // =============================================================

  Widget _buildVerifyButton() {
    return Obx(
          () => SizedBox(
        width: double.infinity,
        height: 62,

        child: Material(
          color: Colors.transparent,

          child: InkWell(
            onTap:
            controller.isLoading.value
                ? null
                : controller.verifyOtp,

            borderRadius:
            BorderRadius.circular(20),

            child: Ink(
              decoration: BoxDecoration(
                gradient:
                const LinearGradient(
                  begin:
                  Alignment.centerLeft,

                  end:
                  Alignment.centerRight,

                  colors: [
                    AppColors.secondary,
                    AppColors.primary,
                  ],
                ),

                borderRadius:
                BorderRadius.circular(20),

                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary
                        .withValues(alpha: 0.25),

                    blurRadius: 18,

                    offset:
                    const Offset(0, 8),
                  ),
                ],
              ),

              child: Row(
                children: [

                  const Spacer(),

                  if (controller
                      .isLoading
                      .value)

                    const SizedBox(
                      width: 24,
                      height: 24,

                      child:
                      CircularProgressIndicator(
                        color: Colors.white,

                        strokeWidth: 2.5,
                      ),
                    )
                  else
                    const Text(
                      'Verify OTP',

                      style: TextStyle(
                        color: Colors.white,

                        fontSize: 18,

                        fontWeight:
                        FontWeight.w700,
                      ),
                    ),

                  const Spacer(),

                  const Padding(
                    padding:
                    EdgeInsets.only(
                      right: 20,
                    ),

                    child: Icon(
                      Icons
                          .arrow_forward_rounded,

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
  // RESEND OTP
  // =============================================================

  Widget _buildResend() {
    return Center(
      child: Obx(
            () {
          final seconds =
              controller
                  .secondsRemaining
                  .value;

          if (seconds > 0) {
            return Text.rich(
              TextSpan(
                children: [

                  const TextSpan(
                    text:
                    'Resend OTP in ',
                  ),

                  TextSpan(
                    text:
                    '${seconds}s',

                    style:
                    const TextStyle(
                      color:
                      AppColors.primary,

                      fontWeight:
                      FontWeight.w700,
                    ),
                  ),
                ],
              ),

              style: const TextStyle(
                color:
                AppColors.textSecondary,

                fontSize: 14,
              ),
            );
          }

          return GestureDetector(
            onTap:
            controller.resendOtp,

            child: const Text(
              'Resend OTP',

              style: TextStyle(
                color:
                AppColors.primary,

                fontSize: 15,

                fontWeight:
                FontWeight.w700,
              ),
            ),
          );
        },
      ),
    );
  }

  // =============================================================
  // MASK MOBILE NUMBER
  // =============================================================

  String _maskedNumber(String number) {
    if (number.length < 4) {
      return '+91 $number';
    }

    return '+91 ******${number.substring(number.length - 4)}';
  }
}