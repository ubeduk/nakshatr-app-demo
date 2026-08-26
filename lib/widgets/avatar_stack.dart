import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';

class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar({
    super.key,
    required this.initials,
    this.size = 40,
    this.background = AppColors.secondary,
  });

  final String initials;
  final double size;
  final Color background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.white, width: 2),
      ),
      child: Text(
        initials,
        style: TextStyle(
          color: AppColors.white,
          fontWeight: FontWeight.w700,
          fontSize: size * 0.36,
        ),
      ),
    );
  }
}

class AvatarStack extends StatelessWidget {
  const AvatarStack({super.key, required this.initialsList, this.size = 36});

  final List<String> initialsList;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = [
      AppColors.primary,
      AppColors.secondary,
      AppColors.navy,
      AppColors.success,
      AppColors.locked,
    ];
    return SizedBox(
      height: size,
      width: size + (initialsList.length - 1) * size * 0.62,
      child: Stack(
        children: [
          for (var i = 0; i < initialsList.length; i++)
            Positioned(
              left: i * size * 0.62,
              child: InitialsAvatar(
                initials: initialsList[i],
                size: size,
                background: colors[i % colors.length],
              ),
            ),
        ],
      ),
    );
  }
}
