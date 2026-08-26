import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';

/// Rounded hero-image placeholder (gradient + icon) used wherever the design
/// calls for a real photo — drone hardware, team group shots, field-test
/// imagery — that this repo has no licensed assets for. Swap for
/// `Image.asset`/`Image.network` once real photography is available.
class PhotoBanner extends StatelessWidget {
  const PhotoBanner({
    super.key,
    required this.icon,
    this.height = 140,
    this.borderRadius = 18,
    this.colors = const [AppColors.secondary, AppColors.navy],
    this.overlay,
  });

  final IconData icon;
  final double height;
  final double borderRadius;
  final List<Color> colors;
  final Widget? overlay;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: SizedBox(
        width: double.infinity,
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: colors,
                ),
              ),
            ),
            Center(
              child: Icon(icon, size: height * 0.34, color: AppColors.white.withValues(alpha: 0.9)),
            ),
            ?overlay,
          ],
        ),
      ),
    );
  }
}
