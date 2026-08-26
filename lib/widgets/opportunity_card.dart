import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import '../data/models/opportunity.dart';
import 'status_pill.dart';

class OpportunityCard extends StatelessWidget {
  const OpportunityCard({
    super.key,
    required this.title,
    required this.orgName,
    required this.type,
    required this.location,
    this.deadlineLabel,
    this.orgVerified = true,
    this.interestState,
    this.onTap,
  });

  final String title;
  final String orgName;
  final OpportunityType type;
  final String location;
  final String? deadlineLabel;
  final bool orgVerified;
  final InterestState? interestState;
  final VoidCallback? onTap;

  IconData get _typeIcon {
    switch (type) {
      case OpportunityType.internship:
        return Icons.work_outline_rounded;
      case OpportunityType.competition:
        return Icons.emoji_events_outlined;
      case OpportunityType.fieldTest:
        return Icons.agriculture_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.indicatorInactive),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: AppColors.lightBlue, borderRadius: BorderRadius.circular(13)),
                  child: Icon(_typeIcon, color: AppColors.secondary, size: 21),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              orgName,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                            ),
                          ),
                          if (orgVerified) ...[
                            const SizedBox(width: 4),
                            const Icon(Icons.verified_rounded, size: 13, color: AppColors.success),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
                if (interestState == InterestState.interestSent)
                  const StatusPill(
                    label: 'Interest Sent',
                    foreground: AppColors.success,
                    background: AppColors.successBackground,
                    icon: Icons.check_circle_rounded,
                  ),
              ],
            ),
            const SizedBox(height: 10),
            // Wrap (not Row) so location + deadline fall onto a second line
            // instead of overflowing on narrow phones — both are meaningful
            // info, so neither should get silently clipped. Each item is
            // also width-capped with its own text ellipsized: a
            // mainAxisSize.min Row still reports its full unwrapped width to
            // Wrap, so a single long string (e.g. a long location name) can
            // overflow on its own even inside a Wrap unless bounded here.
            Wrap(
              spacing: 14,
              runSpacing: 6,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 220),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.place_outlined, size: 13, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          location,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
                        ),
                      ),
                    ],
                  ),
                ),
                if (deadlineLabel != null)
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 220),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.event_outlined, size: 13, color: AppColors.textSecondary),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            deadlineLabel!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 11.5, color: AppColors.textSecondary),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
