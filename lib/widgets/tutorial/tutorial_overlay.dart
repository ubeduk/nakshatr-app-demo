import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../app/theme/app_colors.dart';
import 'tutorial_step.dart';

/// Full-screen coach-mark overlay: dims everything except a spotlighted
/// target widget (read live from the step's [GlobalKey]) and shows a
/// tooltip card with Skip/Next controls. Steps with a null key render as a
/// plain centered intro/outro card with no cutout.
///
/// Animated throughout: the whole overlay fades in on first appearance, the
/// spotlight glides from one target to the next instead of jumping, the
/// card fades/slides between steps, and the spotlight border pulses gently
/// to draw the eye. Every animation is one-shot or bounded (never an
/// unbounded repeat), so `pumpAndSettle()` still terminates in tests.
class TutorialOverlay extends StatefulWidget {
  const TutorialOverlay({
    super.key,
    required this.steps,
    required this.onFinished,
  });

  final List<TutorialStep> steps;
  final VoidCallback onFinished;

  @override
  State<TutorialOverlay> createState() => _TutorialOverlayState();
}

class _TutorialOverlayState extends State<TutorialOverlay> with SingleTickerProviderStateMixin {
  int _index = 0;

  // Drives the spotlight gliding from the previous target to the next one.
  // Only used when both the outgoing and incoming steps have a real target
  // rect — a step with no target (intro/outro) has nothing sensible to
  // morph from/to, so that case just lets the cutout appear/disappear with
  // the card's own fade instead of animating the rect.
  late final AnimationController _moveController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 340),
  );
  late final Animation<double> _moveCurve = CurvedAnimation(parent: _moveController, curve: Curves.easeOutCubic);
  RectTween? _rectTween;

  @override
  void dispose() {
    _moveController.dispose();
    super.dispose();
  }

  Rect? _targetRect(GlobalKey key) {
    final renderObject = key.currentContext?.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.attached) return null;
    final topLeft = renderObject.localToGlobal(Offset.zero);
    return topLeft & renderObject.size;
  }

  Rect? _highlightRectFor(TutorialStep step) {
    if (step.key == null) return null;
    return _targetRect(step.key!)?.inflate(8);
  }

  void _goTo(int newIndex) {
    final fromRect = _highlightRectFor(widget.steps[_index]);
    final toRect = _highlightRectFor(widget.steps[newIndex]);
    setState(() {
      _index = newIndex;
      _rectTween = (fromRect != null && toRect != null) ? RectTween(begin: fromRect, end: toRect) : null;
    });
    _moveController.forward(from: 0);
  }

  void _next() {
    if (_index < widget.steps.length - 1) {
      _goTo(_index + 1);
    } else {
      widget.onFinished();
    }
  }

  @override
  Widget build(BuildContext context) {
    final step = widget.steps[_index];
    final screenSize = MediaQuery.of(context).size;
    final targetKey = step.key;
    final rect = targetKey != null ? _targetRect(targetKey) : null;

    // Target not laid out yet (e.g. lives on a tab that hasn't built) —
    // silently skip to the next step rather than showing a broken spotlight.
    if (targetKey != null && rect == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _next());
      return const SizedBox.shrink();
    }

    final highlightRect = rect?.inflate(8);

    return Positioned.fill(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {},
        // Entrance: the whole overlay (scrim + card) fades in once on the
        // tour's first appearance. flutter_animate matches this back to the
        // same underlying Element on later rebuilds (step changes), so it
        // does not replay every time setState fires — only on first mount.
        child: Stack(
          children: [
            // Scrim + spotlight cutout + its pulsing border share one
            // animated rect (the border would otherwise "teleport" ahead
            // of the gliding cutout if it read the un-animated target rect
            // instead). Bundled into a single Stack entry so the outer
            // Stack's children list keeps a stable shape across rebuilds —
            // an `if` here would shift the AnimatedSwitcher below to a
            // different index whenever a spotlighted step neighbors a
            // non-spotlighted one, causing Flutter to tear down and
            // recreate its State (and thus its in-flight transition)
            // instead of reusing it.
            AnimatedBuilder(
              animation: _moveCurve,
              builder: (context, _) {
                final animatedRect = _rectTween?.evaluate(_moveCurve) ?? highlightRect;
                return Stack(
                  children: [
                    CustomPaint(
                      size: screenSize,
                      painter: _SpotlightPainter(rect: animatedRect),
                    ),
                    _PulsingSpotlightBorder(rect: animatedRect),
                  ],
                );
              },
            ),
            _TutorialCard(
              step: step,
              index: _index,
              total: widget.steps.length,
              highlightRect: highlightRect,
              screenSize: screenSize,
              onNext: _next,
              onSkip: widget.onFinished,
            ),
          ],
        ).animate().fadeIn(duration: 280.ms, curve: Curves.easeOut),
      ),
    );
  }
}

/// Fades in a stroke around the spotlight rect and pulses it a handful of
/// times to draw the eye — bounded, not infinite, so it settles for tests.
class _PulsingSpotlightBorder extends StatelessWidget {
  const _PulsingSpotlightBorder({required this.rect});

  final Rect? rect;

  @override
  Widget build(BuildContext context) {
    if (rect == null) return const SizedBox.shrink();
    return Positioned.fromRect(
      rect: rect!,
      child: IgnorePointer(
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.primary, width: 2.5),
          ),
        )
            .animate(onPlay: (c) => c.repeat(reverse: true, count: 5))
            .fadeIn(duration: 700.ms, curve: Curves.easeInOut, begin: 0.35),
      ),
    );
  }
}

class _SpotlightPainter extends CustomPainter {
  _SpotlightPainter({required this.rect});

  final Rect? rect;

  @override
  void paint(Canvas canvas, Size size) {
    final scrim = Paint()..color = Colors.black.withValues(alpha: 0.74);
    canvas.saveLayer(Offset.zero & size, Paint());
    canvas.drawRect(Offset.zero & size, scrim);
    if (rect != null) {
      final cutout = RRect.fromRectAndRadius(rect!, const Radius.circular(18));
      canvas.drawRRect(cutout, Paint()..blendMode = BlendMode.clear);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SpotlightPainter oldDelegate) => oldDelegate.rect != rect;
}

class _TutorialCard extends StatelessWidget {
  const _TutorialCard({
    required this.step,
    required this.index,
    required this.total,
    required this.highlightRect,
    required this.screenSize,
    required this.onNext,
    required this.onSkip,
  });

  final TutorialStep step;
  final int index;
  final int total;
  final Rect? highlightRect;
  final Size screenSize;
  final VoidCallback onNext;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final cardBox = Container(
      key: ValueKey(index),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(color: AppColors.navy.withValues(alpha: 0.28), blurRadius: 28, offset: const Offset(0, 12)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gradient accent strip — a different top treatment from a plain
          // flat card, and ties this container back to the same navy/blue
          // gradient language used on the Home/Journey/Explore heroes.
          Container(
            height: 6,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [AppColors.navy, AppColors.secondary]),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (step.icon != null) ...[
                      Container(
                        width: 44,
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [AppColors.secondary, AppColors.navy],
                          ),
                          boxShadow: [
                            BoxShadow(color: AppColors.secondary.withValues(alpha: 0.35), blurRadius: 12, offset: const Offset(0, 4)),
                          ],
                        ),
                        child: Icon(step.icon, size: 22, color: AppColors.white),
                      ),
                      const SizedBox(width: 14),
                    ],
                    Expanded(
                      child: Text(
                        step.title,
                        style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  step.description,
                  style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5),
                ),
                const SizedBox(height: 18),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _ProgressDots(total: total, index: index),
                    Row(
                      children: [
                        TextButton(
                          onPressed: onSkip,
                          child: const Text('Skip', style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
                        ),
                        const SizedBox(width: 4),
                        ElevatedButton(
                          onPressed: onNext,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.secondary,
                            foregroundColor: AppColors.white,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(index == total - 1 ? 'Got it' : 'Next', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                              const SizedBox(width: 4),
                              Icon(index == total - 1 ? Icons.check_rounded : Icons.arrow_forward_rounded, size: 16),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );

    // Only the card box itself fades/slides between steps — Positioned (the
    // outer wrapper below) must stay a direct Stack child, so the animated
    // transition can't wrap it without breaking that contract.
    final card = AnimatedSwitcher(
      duration: const Duration(milliseconds: 240),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero).animate(animation),
          child: child,
        ),
      ),
      child: cardBox,
    );

    // No target (intro/outro) — center the card on screen.
    if (highlightRect == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: card,
        ),
      );
    }

    // Prefer placing the card below the target; flip above if there isn't
    // enough room beneath it.
    const cardEstimateHeight = 190.0;
    final showBelow = highlightRect!.bottom + cardEstimateHeight < screenSize.height;

    return Positioned(
      left: 20,
      right: 20,
      top: showBelow ? highlightRect!.bottom + 16 : null,
      bottom: showBelow ? null : screenSize.height - highlightRect!.top + 16,
      child: card,
    );
  }
}

/// Step indicator — a pill-shaped active dot among small inactive ones,
/// animating its width/color as the tour advances. Carries the "x of y"
/// count as a tooltip (hidden by default) rather than visible text, since
/// the dots themselves are now the primary progress cue.
class _ProgressDots extends StatelessWidget {
  const _ProgressDots({required this.total, required this.index});

  final int total;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: '${index + 1} of $total',
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < total; i++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOut,
              margin: EdgeInsets.only(right: i == total - 1 ? 0 : 5),
              width: i == index ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: i == index ? AppColors.secondary : AppColors.indicatorInactive,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
        ],
      ),
    );
  }
}
