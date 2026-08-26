import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';

/// Shared top bar: back chevron, title, optional trailing action icon
/// (defaults to search, matching the reference design's list/detail screens).
class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  const AppTopBar({
    super.key,
    required this.title,
    this.onTrailingTap,
    this.trailingIcon = Icons.search_rounded,
    this.showTrailing = true,
  });

  final String title;
  final VoidCallback? onTrailingTap;
  final IconData trailingIcon;
  final bool showTrailing;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      iconTheme: const IconThemeData(color: AppColors.textPrimary),
      title: Text(
        title,
        style: const TextStyle(color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w700),
      ),
      actions: showTrailing
          ? [
              IconButton(
                onPressed: onTrailingTap ?? () {},
                icon: Icon(trailingIcon, color: AppColors.textPrimary),
              ),
            ]
          : null,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
