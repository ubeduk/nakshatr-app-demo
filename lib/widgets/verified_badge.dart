import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import 'status_pill.dart';

class VerifiedBadge extends StatelessWidget {
  const VerifiedBadge({super.key, this.label = 'Verified'});

  final String label;

  @override
  Widget build(BuildContext context) {
    return StatusPill(
      label: label,
      foreground: AppColors.success,
      background: AppColors.successBackground,
      icon: Icons.verified_rounded,
    );
  }
}
