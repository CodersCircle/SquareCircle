import 'package:material_ui/material_ui.dart';

import '../foundation/sc_geometry.dart';
import '../foundation/sc_shadows.dart';
import '../foundation/sc_spacing.dart';
import '../theme/sc_theme.dart';

/// Destination item for [ScFloatingNavBar].
@immutable
final class ScNavItem {
  const ScNavItem({
    required this.label,
    required this.icon,
    this.activeIcon,
  });

  final String label;
  final Widget icon;
  final Widget? activeIcon;
}

/// Floating squircle bottom navigation bar with soft ambient elevation and
/// overflow-safe labels.
class ScFloatingNavBar extends StatelessWidget {
  const ScFloatingNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.elevation = ScElevation.floating,
    this.shadows,
    this.maxWidth = 460,
  });

  final List<ScNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final ScElevation elevation;
  final List<BoxShadow>? shadows;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final shape = ScGeometry.squircle(radius: 28, side: theme.hairlineBorder);

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          ScSpacing.md,
          ScSpacing.xs,
          ScSpacing.md,
          ScSpacing.sm,
        ),
        child: Align(
          alignment: Alignment.bottomCenter,
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: DecoratedBox(
              decoration: ShapeDecoration(
                color: theme.colors.surfaceElevated,
                shape: shape,
                shadows: shadows ?? theme.shadowsFor(elevation),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    for (var i = 0; i < items.length; i++)
                      Expanded(
                        child: _ScNavTile(
                          item: items[i],
                          selected: i == currentIndex,
                          onTap: () => onTap(i),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ScNavTile extends StatelessWidget {
  const _ScNavTile({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final ScNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final tileShape = ScGeometry.squircle(radius: 20);
    final color = selected ? theme.colors.primary : theme.colors.textMuted;

    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        customBorder: tileShape,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: ShapeDecoration(
            color: selected
                ? theme.colors.surfaceMuted
                : Colors.transparent,
            shape: tileShape,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconTheme.merge(
                data: IconThemeData(color: color, size: 20),
                child: selected ? (item.activeIcon ?? item.icon) : item.icon,
              ),
              const SizedBox(height: 3),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.typography.meta.copyWith(
                  color: color,
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
