import 'package:flutter/material.dart';

import 'tag_chip.dart';

/// Horizontal row of single-select filter chips (e.g. "All / Internships /
/// Jobs / Competitions").
class FilterChipBar extends StatelessWidget {
  const FilterChipBar({
    super.key,
    required this.options,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<String> options;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < options.length; i++) ...[
            TagChip(
              label: options[i],
              selected: i == selectedIndex,
              onTap: () => onSelected(i),
            ),
            if (i != options.length - 1) const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}
