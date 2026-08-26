import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// Wraps [child] with a consistent fade + slide-up entrance animation,
/// staggered by [index] so a screen's sections cascade in on load rather
/// than popping in all at once.
class FadeSlideIn extends StatelessWidget {
  const FadeSlideIn({super.key, required this.index, required this.child});

  final int index;
  final Widget child;

  static const _stagger = Duration(milliseconds: 70);
  static const _duration = Duration(milliseconds: 380);

  @override
  Widget build(BuildContext context) {
    return child
        .animate(delay: _stagger * index)
        .fadeIn(duration: _duration, curve: Curves.easeOut)
        .slideY(begin: 0.08, end: 0, duration: _duration, curve: Curves.easeOut);
  }
}
