import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/models/persona.dart';
import '../controllers/persona_selector_controller.dart';

class PersonaSelectorView extends GetView<PersonaSelectorController> {
  const PersonaSelectorView({super.key});

  static const _options = [
    (
      persona: Persona.student,
      title: 'Student',
      subtitle: 'Experience the 30-day journey',
      icon: Icons.school_rounded,
    ),
    (
      persona: Persona.alumni,
      title: 'Alumni',
      subtitle: 'Explore alumni experience',
      icon: Icons.workspace_premium_rounded,
    ),
    (
      persona: Persona.employer,
      title: 'Employer',
      subtitle: 'Discover verified talent',
      icon: Icons.business_center_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.splashTop, AppColors.splashMiddle, AppColors.splashBottom],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 28),
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [AppColors.primary, AppColors.secondary]),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.flight_takeoff_rounded, color: AppColors.white, size: 20),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'NAKSHATR',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Learn. Build. Verify. Connect.',
                  style: TextStyle(fontSize: 12.5, color: AppColors.white.withValues(alpha: 0.6)),
                ),
                const SizedBox(height: 36),
                const Text(
                  'Choose a persona to continue',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.white),
                ),
                const SizedBox(height: 4),
                Text(
                  'See how learning becomes verified capability, and then opportunity.',
                  style: TextStyle(fontSize: 12.5, color: AppColors.white.withValues(alpha: 0.65), height: 1.4),
                ),
                const SizedBox(height: 26),
                Expanded(
                  child: ListView.separated(
                    itemCount: _options.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 14),
                    itemBuilder: (context, index) {
                      final option = _options[index];
                      return _PersonaRow(
                        title: option.title,
                        subtitle: option.subtitle,
                        icon: option.icon,
                        onTap: () => controller.enter(option.persona),
                      );
                    },
                  ),
                ),
                Center(
                  child: TextButton.icon(
                    onPressed: controller.resetDemo,
                    icon: Icon(Icons.restart_alt_rounded, size: 18, color: AppColors.white.withValues(alpha: 0.55)),
                    label: Text(
                      'Reset Demo',
                      style: TextStyle(color: AppColors.white.withValues(alpha: 0.55), fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PersonaRow extends StatelessWidget {
  const _PersonaRow({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.white.withValues(alpha: 0.12)),
        ),  
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.primary, AppColors.secondary]),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppColors.white, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700, color: AppColors.white),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: AppColors.white.withValues(alpha: 0.6)),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, color: AppColors.white.withValues(alpha: 0.5)),
          ],
        ),
      ),
    );
  }
}
