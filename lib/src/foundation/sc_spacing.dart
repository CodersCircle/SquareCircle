/// Spacing and radius scale tokens for Square Circle UI (4pt base grid).
abstract final class ScSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;
}

/// Squircle corner radius tokens.
abstract final class ScRadii {
  static const double sm = 12;
  static const double md = 18;
  static const double lg = 24;
  static const double card = 32;
  static const double dialog = 34;
  static const double pill = 999;

  /// Computes a concentric inner radius for nested media or surfaces inside a
  /// squircle container of [outerRadius] with [inset] padding.
  static double concentric(double outerRadius, double inset) {
    return (outerRadius - inset).clamp(8.0, outerRadius);
  }
}

