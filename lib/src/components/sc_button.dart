import 'package:material_ui/material_ui.dart';

import '../foundation/sc_geometry.dart';
import '../foundation/sc_shadows.dart';
import '../foundation/sc_spacing.dart';
import '../theme/sc_theme.dart';

/// Visual variants for [ScButton].
enum ScButtonVariant { primary, secondary, surface, ghost }

/// Size presets for [ScButton].
enum ScButtonSize { sm, md, lg }

/// Squircle button with adaptive sizing, subtle elevation, and zero overflow.
class ScButton extends StatelessWidget {
  const ScButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.leading,
    this.trailing,
    this.variant = ScButtonVariant.primary,
    this.size = ScButtonSize.md,
    this.radius,
    this.elevation,
    this.shadows,
    this.isLoading = false,
    this.expanded = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? leading;
  final Widget? trailing;
  final ScButtonVariant variant;
  final ScButtonSize size;
  final double? radius;
  final ScElevation? elevation;
  final List<BoxShadow>? shadows;
  final bool isLoading;
  final bool expanded;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final enabled = onPressed != null && !isLoading;

    final (bg, fg, border, defaultElev) = switch (variant) {
      ScButtonVariant.primary => (
          theme.colors.primary,
          theme.colors.onPrimary,
          BorderSide.none,
          ScElevation.soft,
        ),
      ScButtonVariant.secondary => (
          theme.colors.accent,
          theme.colors.onAccent,
          BorderSide.none,
          ScElevation.soft,
        ),
      ScButtonVariant.surface => (
          theme.colors.surface,
          theme.colors.textPrimary,
          theme.hairlineBorder,
          ScElevation.subtle,
        ),
      ScButtonVariant.ghost => (
          Colors.transparent,
          theme.colors.textPrimary,
          BorderSide.none,
          ScElevation.none,
        ),
    };

    final (minHeight, hPad, fontSize) = switch (size) {
      ScButtonSize.sm => (38.0, 14.0, 13.0),
      ScButtonSize.md => (46.0, 18.0, 14.5),
      ScButtonSize.lg => (54.0, 22.0, 15.5),
    };

    final shape = ScGeometry.squircle(
      radius: radius ?? theme.controlRadius,
      side: border,
    );
    final effectiveShadows =
        shadows ?? (enabled ? theme.shadowsFor(elevation ?? defaultElev) : const []);

    final content = Row(
      mainAxisSize: expanded ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (isLoading) ...[
          SizedBox.square(
            dimension: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: fg,
            ),
          ),
          const SizedBox(width: ScSpacing.xs),
        ] else if (leading != null) ...[
          IconTheme.merge(data: IconThemeData(color: fg, size: 18), child: leading!),
          const SizedBox(width: ScSpacing.xs),
        ],
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.typography.label.copyWith(
              color: fg,
              fontSize: fontSize,
            ),
          ),
        ),
        if (trailing != null && !isLoading) ...[
          const SizedBox(width: ScSpacing.xs),
          IconTheme.merge(data: IconThemeData(color: fg, size: 18), child: trailing!),
        ],
      ],
    );

    return Opacity(
      opacity: enabled ? 1.0 : 0.5,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: bg,
          shape: shape,
          shadows: effectiveShadows,
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            customBorder: shape,
            onTap: enabled ? onPressed : null,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: minHeight),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: hPad, vertical: 10),
                child: content,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Signature circular floating icon button (like the top-right menu button in
/// the Square Circle reference design).
class ScCircleIconButton extends StatelessWidget {
  const ScCircleIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.size = 44,
    this.backgroundColor,
    this.elevation = ScElevation.subtle,
    this.shadows,
    this.tooltip,
  });

  final Widget icon;
  final VoidCallback? onPressed;
  final double size;
  final Color? backgroundColor;
  final ScElevation elevation;
  final List<BoxShadow>? shadows;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final shape = ScGeometry.circle(side: theme.hairlineBorder);
    final button = DecoratedBox(
      decoration: ShapeDecoration(
        color: backgroundColor ?? theme.colors.surface,
        shape: shape,
        shadows: shadows ?? theme.shadowsFor(elevation),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          customBorder: shape,
          onTap: onPressed,
          child: SizedBox.square(
            dimension: size,
            child: Center(child: icon),
          ),
        ),
      ),
    );

    if (tooltip != null) {
      return Tooltip(message: tooltip!, child: button);
    }
    return button;
  }
}
