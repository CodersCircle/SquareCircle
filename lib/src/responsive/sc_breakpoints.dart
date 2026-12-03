import 'package:flutter/widgets.dart';

/// Semantic viewport size classes for Square Circle UI's auto-adaptive system.
enum ScScreenSize {
  /// Small phones (`< 360dp`).
  compact,

  /// Standard and large phones (`360dp – 599dp`).
  medium,

  /// Tablets and large foldables (`600dp – 1023dp`).
  expanded,

  /// Desktop and wide displays (`>= 1024dp`).
  large,
}

/// Breakpoint utilities and adaptive metrics derived from viewport width,
/// orientation, and text scaling.
abstract final class ScBreakpoints {
  static const double compactMax = 360;
  static const double mediumMax = 600;
  static const double expandedMax = 1024;

  static ScScreenSize fromWidth(double width) {
    if (width < compactMax) return ScScreenSize.compact;
    if (width < mediumMax) return ScScreenSize.medium;
    if (width < expandedMax) return ScScreenSize.expanded;
    return ScScreenSize.large;
  }

  static ScScreenSize of(BuildContext context) {
    return fromWidth(MediaQuery.sizeOf(context).width);
  }

  /// Adaptive horizontal page gutter based on screen class.
  static double pagePadding(ScScreenSize size) => switch (size) {
        ScScreenSize.compact => 12,
        ScScreenSize.medium => 16,
        ScScreenSize.expanded => 24,
        ScScreenSize.large => 32,
      };

  /// Adaptive grid spacing between cards.
  static double gridGap(ScScreenSize size) => switch (size) {
        ScScreenSize.compact => 10,
        ScScreenSize.medium => 14,
        ScScreenSize.expanded => 16,
        ScScreenSize.large => 20,
      };

  /// Default adaptive column count for card grids.
  static int gridColumns(ScScreenSize size, {Orientation? orientation}) {
    final isLandscape = orientation == Orientation.landscape;
    return switch (size) {
      ScScreenSize.compact => isLandscape ? 2 : 1,
      ScScreenSize.medium => isLandscape ? 3 : 2,
      ScScreenSize.expanded => isLandscape ? 4 : 3,
      ScScreenSize.large => 4,
    };
  }

  /// Adaptive inner card padding.
  static double cardPadding(ScScreenSize size) => switch (size) {
        ScScreenSize.compact => 14,
        ScScreenSize.medium => 16,
        ScScreenSize.expanded => 18,
        ScScreenSize.large => 20,
      };
}

