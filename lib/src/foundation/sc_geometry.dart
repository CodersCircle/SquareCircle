import 'package:flutter/widgets.dart';

/// Squircle and Circle shape builders powered by Flutter's native
/// [RoundedSuperellipseBorder] for true continuous-corner curvature.
abstract final class ScGeometry {
  /// Returns a continuous-corner squircle [ShapeBorder].
  static RoundedSuperellipseBorder squircle({
    double radius = 32,
    BorderSide side = BorderSide.none,
  }) {
    return RoundedSuperellipseBorder(
      borderRadius: BorderRadius.circular(radius),
      side: side,
    );
  }

  /// Returns a squircle [ShapeBorder] with custom per-corner [BorderRadius].
  static RoundedSuperellipseBorder squircleBorderRadius({
    required BorderRadiusGeometry borderRadius,
    BorderSide side = BorderSide.none,
  }) {
    return RoundedSuperellipseBorder(
      borderRadius: borderRadius,
      side: side,
    );
  }

  /// Returns a pure circular [ShapeBorder].
  static CircleBorder circle({BorderSide side = BorderSide.none}) {
    return CircleBorder(side: side);
  }

  /// Returns a [ShapeDecoration] with squircle geometry, subtle border, and
  /// customizable shadows.
  static ShapeDecoration squircleDecoration({
    required Color color,
    double radius = 32,
    BorderSide side = BorderSide.none,
    List<BoxShadow>? shadows,
  }) {
    return ShapeDecoration(
      color: color,
      shape: squircle(radius: radius, side: side),
      shadows: shadows,
    );
  }

  /// Returns a [ShapeDecoration] with circular geometry, subtle border, and
  /// customizable shadows.
  static ShapeDecoration circleDecoration({
    required Color color,
    BorderSide side = BorderSide.none,
    List<BoxShadow>? shadows,
  }) {
    return ShapeDecoration(
      color: color,
      shape: circle(side: side),
      shadows: shadows,
    );
  }
}
