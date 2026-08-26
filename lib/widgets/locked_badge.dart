import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import 'status_pill.dart';

class LockedBadge extends StatelessWidget {
  const LockedBadge({super.key, this.label = 'Locked'});

  final String label;

  @override
  Widget build(BuildContext context) {
    return StatusPill(
      label: label,
      foreground: AppColors.locked,
      background: AppColors.lockedBackground,
      icon: Icons.lock_rounded,
    );
  }
}

class ActivePill extends StatelessWidget {
  const ActivePill({super.key, this.label = 'In Progress'});

  final String label;

  @override
  Widget build(BuildContext context) {
    return StatusPill(
      label: label,
      foreground: AppColors.secondary,
      background: AppColors.lightBlue,
      icon: Icons.autorenew_rounded,
    );
  }
}
