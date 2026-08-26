import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../data/models/evidence.dart';

/// Placeholder evidence tile (gradient + icon) — this repo has no real
/// evidence photography, so thumbnails are stylized rather than photographic.
class EvidenceThumbnail extends StatelessWidget {
  const EvidenceThumbnail({super.key, required this.evidence, this.size = 76});

  final Evidence evidence;
  final double size;

  IconData get _icon {
    switch (evidence.type) {
      case EvidenceType.photo:
        return Icons.photo_camera_rounded;
      case EvidenceType.video:
        return Icons.videocam_rounded;
      case EvidenceType.measurement:
        return Icons.speed_rounded;
      case EvidenceType.note:
        return Icons.sticky_note_2_rounded;
      case EvidenceType.verification:
        return Icons.fact_check_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.lightBlueSecondary, AppColors.lightBlue],
            ),
          ),
          child: Icon(_icon, color: AppColors.secondary, size: size * 0.4),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: size,
          child: Text(
            evidence.caption,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
          ),
        ),
      ],
    );
  }
}
