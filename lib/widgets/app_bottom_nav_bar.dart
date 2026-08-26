import 'package:flutter/material.dart';

import '../app/theme/app_colors.dart';
import 'drone_icon.dart';
import 'journey_icon.dart';

/// Floating "device" style bottom navigation bar: two white capsule wings
/// with a blue edge glow, joined by a raised circular lens-style hub that
/// houses the center Fly/Explore drone button. 5 destinations total:
/// Home, Journey, Fly (center), Opportunities, Me.
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.itemKeys,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  /// Optional 5-entry list (Home, Journey, center hub, Opportunities, Me)
  /// used to spotlight individual nav items during the tutorial tour.
  final List<GlobalKey?>? itemKeys;

  GlobalKey? _keyFor(int index) => itemKeys != null && index < itemKeys!.length ? itemKeys![index] : null;

  static const centerIndex = 2;

  static const double _barHeight = 64;
  static const double _hubSize = 84;
  static const double _hubGapWidth = 96;
  static const double _hubPoke = 30;

  static final BorderRadiusGeometry _leftWingRadius = BorderRadius.only(
    topLeft: Radius.circular(_barHeight / 2),
    bottomLeft: Radius.circular(_barHeight / 2),
    topRight: const Radius.circular(20),
    bottomRight: const Radius.circular(20),
  );

  static final BorderRadiusGeometry _rightWingRadius = BorderRadius.only(
    topRight: Radius.circular(_barHeight / 2),
    bottomRight: Radius.circular(_barHeight / 2),
    topLeft: const Radius.circular(20),
    bottomLeft: const Radius.circular(20),
  );

  static final List<BoxShadow> _wingShadow = [
    BoxShadow(
      color: AppColors.navy.withValues(alpha: 0.14),
      blurRadius: 22,
      offset: const Offset(0, 10),
    ),
  ];

  static const LinearGradient _edgeGradient = LinearGradient(
    colors: [AppColors.secondary, AppColors.navy],
  );

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _barHeight + _hubPoke,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            left: 16,
            right: 16,
            bottom: 0,
            height: _barHeight,
            child: Row(
              children: [
                Expanded(
                  child: _wing(
                    radius: _leftWingRadius,
                    slitAlignment: Alignment.centerRight,
                    children: [
                      Expanded(
                        child: KeyedSubtree(
                          key: _keyFor(0),
                          child: _NavItem(
                            iconBuilder: (c) => Icon(Icons.home_rounded, size: 22, color: c),
                            label: 'Home',
                            active: currentIndex == 0,
                            onTap: () => onTap(0),
                          ),
                        ),
                      ),
                      Expanded(
                        child: KeyedSubtree(
                          key: _keyFor(1),
                          child: _NavItem(
                            iconBuilder: (c) => JourneyIcon(size: 22, color: c),
                            label: 'Journey',
                            active: currentIndex == 1,
                            onTap: () => onTap(1),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: _hubGapWidth),
                Expanded(
                  child: _wing(
                    radius: _rightWingRadius,
                    slitAlignment: Alignment.centerLeft,
                    children: [
                      Expanded(
                        child: KeyedSubtree(
                          key: _keyFor(3),
                          child: _NavItem(
                            iconBuilder: (c) => Icon(Icons.work_outline_rounded, size: 22, color: c),
                            label: 'Opportunities',
                            active: currentIndex == 3,
                            onTap: () => onTap(3),
                          ),
                        ),
                      ),
                      Expanded(
                        child: KeyedSubtree(
                          key: _keyFor(4),
                          child: _NavItem(
                            iconBuilder: (c) => Icon(Icons.person_outline_rounded, size: 22, color: c),
                            label: 'Me',
                            active: currentIndex == 4,
                            onTap: () => onTap(4),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            child: KeyedSubtree(
              key: _keyFor(2),
              child: _buildHub(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _wing({
    required BorderRadiusGeometry radius,
    required Alignment slitAlignment,
    required List<Widget> children,
  }) {
    return SizedBox(
      height: _barHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Blue edge glow, peeking out beneath the white face.
          Positioned(
            left: 0,
            right: 0,
            top: 4,
            bottom: -4,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: radius,
                gradient: _edgeGradient,
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: radius,
                boxShadow: _wingShadow,
              ),
              child: Row(children: children),
            ),
          ),
          // Small accent slit facing the hub.
          Align(
            alignment: slitAlignment,
            child: Padding(
              padding: EdgeInsets.only(
                left: slitAlignment == Alignment.centerLeft ? 2 : 0,
                right: slitAlignment == Alignment.centerRight ? 2 : 0,
              ),
              child: Container(
                width: 4,
                height: 20,
                decoration: BoxDecoration(
                  gradient: _edgeGradient,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHub() {
    final bool active = currentIndex == centerIndex;
    return GestureDetector(
      onTap: () => onTap(centerIndex),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: _hubSize,
            height: _hubSize,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.white,
              border: Border.all(color: const Color(0xFFE7ECF5)),
              boxShadow: [
                BoxShadow(
                  color: AppColors.navy.withValues(alpha: 0.20),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFF1F4F9),
              ),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    center: const Alignment(-0.35, -0.45),
                    radius: 1.0,
                    colors: [
                      AppColors.primary.withValues(alpha: 0.95),
                      AppColors.secondary,
                      AppColors.navy,
                    ],
                    stops: const [0.0, 0.55, 1.0],
                  ),
                  border: Border.all(
                    color: AppColors.white.withValues(alpha: 0.35),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: active ? 0.55 : 0.35),
                      blurRadius: active ? 22 : 14,
                      spreadRadius: active ? 1 : 0,
                    ),
                  ],
                ),
                child: const Center(
                  child: DroneIcon(size: 30, color: AppColors.white),
                ),
              ),
            ),
          ),
          const SizedBox(height: 4),
          Container(
            width: 22,
            height: 4,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary.withValues(alpha: active ? 0.9 : 0.6),
                  AppColors.secondary.withValues(alpha: active ? 0.9 : 0.6),
                ],
              ),
              borderRadius: BorderRadius.circular(2),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.5),
                  blurRadius: 6,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.iconBuilder,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final Widget Function(Color color) iconBuilder;
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? AppColors.secondary : AppColors.textPrimary.withValues(alpha: 0.82);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            iconBuilder(color),
            const SizedBox(height: 3),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                color: color,
              ),
            ),
            const SizedBox(height: 3),
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: active ? 16 : 0,
              height: 3,
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
