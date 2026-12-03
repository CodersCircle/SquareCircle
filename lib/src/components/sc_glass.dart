import 'dart:ui';

import 'package:flutter/widgets.dart';

import '../foundation/sc_geometry.dart';
import '../foundation/sc_shadows.dart';
import '../foundation/sc_spacing.dart';
import '../theme/sc_theme.dart';

/// Optional frosted-glass squircle surface with backdrop blur, subtle tint,
/// and hairline border.
class ScGlass extends StatelessWidget {
  /// Creates a frosted-glass squircle container.
  const ScGlass({
    super.key,
    required this.child,
    this.blur = 16,
    this.opacity,
    this.radius,
    this.padding = const EdgeInsets.all(ScSpacing.md),
    this.tintColor,
    this.elevation = ScElevation.subtle,
    this.shadows,
  });

  final Widget child;

  /// Backdrop blur sigma for both X and Y axes. Defaults to `16`.
  final double blur;

  /// Surface tint opacity. Defaults to `0.72` (light) or `0.58` (dark).
  final double? opacity;

  /// Squircle corner radius. Defaults to `ScTheme.of(context).cardRadius`.
  final double? radius;

  final EdgeInsetsGeometry padding;
  final Color? tintColor;
  final ScElevation elevation;
  final List<BoxShadow>? shadows;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final effectiveRadius = radius ?? theme.cardRadius;
    final effectiveOpacity = opacity ?? (theme.isDark ? 0.58 : 0.72);
    final baseTint = tintColor ?? theme.colors.surface;
    final shape = ScGeometry.squircle(
      radius: effectiveRadius,
      side: theme.hairlineBorder,
    );

    return DecoratedBox(
      decoration: ShapeDecoration(
        shape: shape,
        shadows: shadows ?? theme.shadowsFor(elevation),
      ),
      child: ClipPath(
        clipper: ShapeBorderClipper(shape: shape),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: DecoratedBox(
            decoration: ShapeDecoration(
              color: baseTint.withValues(alpha: effectiveOpacity),
              shape: shape,
            ),
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}

