import 'package:flutter/widgets.dart';

import '../foundation/sc_geometry.dart';
import '../foundation/sc_spacing.dart';
import '../theme/sc_theme.dart';

/// Smooth pulsing squircle loading placeholder with zero external dependencies.
class ScSkeleton extends StatefulWidget {
  /// Creates a squircle skeleton placeholder.
  const ScSkeleton({
    super.key,
    this.width,
    this.height = 16,
    this.radius = ScRadii.sm,
    this.isCircle = false,
    this.animate = true,
  });

  /// Optional width. Expands to parent width when null (unless [isCircle]).
  final double? width;

  /// Height of the placeholder (or diameter when [isCircle] is true).
  final double height;

  /// Squircle corner radius. Ignored when [isCircle] is true.
  final double radius;

  /// Renders a circular placeholder (e.g. for avatars).
  final bool isCircle;

  /// Enables subtle pulse animation. Automatically respects reduced-motion.
  final bool animate;

  @override
  State<ScSkeleton> createState() => _ScSkeletonState();
}

class _ScSkeletonState extends State<ScSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    if (widget.animate) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(ScSkeleton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.animate && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final baseColor = theme.colors.surfaceMuted;
    final highlightColor = theme.colors.border.withValues(
      alpha: theme.isDark ? 0.55 : 0.75,
    );
    final shape = widget.isCircle
        ? ScGeometry.circle()
        : ScGeometry.squircle(radius: widget.radius);

    Widget buildBox(Color color) {
      return SizedBox(
        width: widget.isCircle ? widget.height : widget.width,
        height: widget.height,
        child: DecoratedBox(
          decoration: ShapeDecoration(color: color, shape: shape),
        ),
      );
    }

    if (!widget.animate || reduceMotion) {
      return Semantics(
        label: 'Loading',
        child: buildBox(baseColor),
      );
    }

    return Semantics(
      label: 'Loading',
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final color = Color.lerp(baseColor, highlightColor, _controller.value)!;
          return buildBox(color);
        },
      ),
    );
  }
}

