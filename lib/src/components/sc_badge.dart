import 'package:material_ui/material_ui.dart';

import '../foundation/sc_geometry.dart';
import '../foundation/sc_spacing.dart';
import '../theme/sc_theme.dart';

/// Compact squircle badge / chip for tags, statuses, and filters.
class ScBadge extends StatelessWidget {
  const ScBadge({
    super.key,
    required this.label,
    this.leading,
    this.backgroundColor,
    this.foregroundColor,
    this.radius = ScRadii.sm,
    this.onTap,
  });

  final String label;
  final Widget? leading;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double radius;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final bg = backgroundColor ?? theme.colors.surfaceMuted;
    final fg = foregroundColor ?? theme.colors.textSecondary;
    final shape = ScGeometry.squircle(radius: radius, side: theme.hairlineBorder);

    Widget content = Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: 6),
          ],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.typography.meta.copyWith(
                color: fg,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );

    if (onTap != null) {
      content = Material(
        type: MaterialType.transparency,
        child: InkWell(customBorder: shape, onTap: onTap, child: content),
      );
    }

    return DecoratedBox(
      decoration: ShapeDecoration(color: bg, shape: shape),
      child: content,
    );
  }
}
