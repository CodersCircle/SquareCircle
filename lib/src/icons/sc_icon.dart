import 'package:flutter/widgets.dart';
import 'package:hugeicons/hugeicons.dart';

import '../theme/sc_theme.dart';
import 'sc_icon_registry.dart';

/// Square Circle UI icon widget backed by [HugeIcon].
///
/// Provide either a registered [name] (`ScIcon(name: 'home', size: 20)`) or a
/// direct HugeIcons [icon] reference (`ScIcon(icon: HugeIcons.strokeRoundedHome01)`).
class ScIcon extends StatelessWidget {
  /// Creates a Square Circle icon.
  ///
  /// At least one of [icon] or [name] must be provided. If both are given,
  /// [icon] takes precedence.
  const ScIcon({
    super.key,
    this.icon,
    this.name,
    this.size = 20,
    this.color,
    this.strokeWidth = 1.75,
    this.semanticLabel,
    this.fallback,
  }) : assert(
          icon != null || name != null,
          'Provide either `icon` or `name` to ScIcon.',
        );

  /// Direct HugeIcons vector data (e.g. `HugeIcons.strokeRoundedHome01`).
  final ScIconData? icon;

  /// Registered icon name looked up in [ScIconRegistry] (e.g. `'home'`).
  final String? name;

  /// Optional fallback icon used when [name] is not found in [ScIconRegistry].
  final ScIconData? fallback;

  /// Width and height of the icon in logical pixels. Defaults to `20`.
  final double size;

  /// Icon stroke color. Defaults to `ScTheme.of(context).colors.textPrimary`.
  final Color? color;

  /// Stroke width passed to [HugeIcon]. Defaults to `1.75`.
  final double strokeWidth;

  /// Optional accessibility label for screen readers.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final resolvedIcon = icon ??
        (name != null ? ScIconRegistry.resolve(name!) : null) ??
        fallback ??
        HugeIcons.strokeRoundedAlert02;

    final widget = HugeIcon(
      icon: resolvedIcon,
      size: size,
      color: color ?? theme.colors.textPrimary,
      strokeWidth: strokeWidth,
    );

    if (semanticLabel != null) {
      return Semantics(label: semanticLabel, child: widget);
    }
    return widget;
  }
}
