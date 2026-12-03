import 'package:flutter/widgets.dart';

/// Reusable, reduced-motion-aware entrance and micro-interaction animations
/// for Square Circle UI.
class ScMotion extends StatefulWidget {
  /// Creates a smooth fade + slide/scale entrance animation.
  const ScMotion({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 280),
    this.delay = Duration.zero,
    this.curve = Curves.easeOutCubic,
    this.slideOffset = const Offset(0, 0.04),
    this.beginScale = 0.98,
    this.animate = true,
  });

  final Widget child;
  final Duration duration;
  final Duration delay;
  final Curve curve;

  /// Fractional slide offset (e.g. `Offset(0, 0.04)` slides gently upward).
  final Offset slideOffset;

  /// Starting scale factor (`1.0` disables scaling).
  final double beginScale;

  /// Whether to run the entrance animation.
  final bool animate;

  @override
  State<ScMotion> createState() => _ScMotionState();
}

class _ScMotionState extends State<ScMotion>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _curved;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _curved = CurvedAnimation(parent: _controller, curve: widget.curve);
    if (widget.animate) {
      if (widget.delay == Duration.zero) {
        _controller.forward();
      } else {
        Future<void>.delayed(widget.delay, () {
          if (mounted) _controller.forward();
        });
      }
    } else {
      _controller.value = 1;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    if (reduceMotion || !widget.animate) return widget.child;

    return FadeTransition(
      opacity: _curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: widget.slideOffset,
          end: Offset.zero,
        ).animate(_curved),
        child: ScaleTransition(
          scale: Tween<double>(
            begin: widget.beginScale,
            end: 1.0,
          ).animate(_curved),
          child: widget.child,
        ),
      ),
    );
  }
}

