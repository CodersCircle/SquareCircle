import 'package:material_ui/material_ui.dart';

import '../foundation/sc_geometry.dart';
import '../foundation/sc_spacing.dart';
import '../icons/sc_icon.dart';
import '../responsive/sc_adaptive.dart';
import '../responsive/sc_breakpoints.dart';
import '../theme/sc_theme.dart';
import 'sc_button.dart';
import 'sc_navigation.dart';

/// Ready-made responsive dashboard shell that renders a persistent sidebar on
/// desktop/tablet and a drawer + top bar on mobile.
class ScDashboard extends StatelessWidget {
  const ScDashboard({
    super.key,
    required this.title,
    required this.items,
    required this.currentIndex,
    required this.onSelect,
    required this.body,
    this.brand,
    this.actions = const [],
    this.bottomNavigationBar,
    this.sidebarWidth = 250,
  });

  final String title;
  final List<ScNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onSelect;
  final Widget body;
  final Widget? brand;
  final List<Widget> actions;
  final Widget? bottomNavigationBar;
  final double sidebarWidth;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);

    return ScAdaptiveBuilder(
      builder: (context, screenSize, _) {
        final showSidebar = screenSize == ScScreenSize.expanded ||
            screenSize == ScScreenSize.large;

        final sidebar = _DashboardSidebar(
          brand: brand ?? Text(title, style: theme.typography.title),
          items: items,
          currentIndex: currentIndex,
          onSelect: (index) {
            onSelect(index);
            if (!showSidebar && Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            }
          },
        );

        if (showSidebar) {
          return Scaffold(
            backgroundColor: theme.colors.background,
            body: SafeArea(
              child: Row(
                children: [
                  SizedBox(width: sidebarWidth, child: sidebar),
                  Expanded(
                    child: Column(
                      children: [
                        _DashboardTopBar(title: title, actions: actions),
                        Expanded(child: body),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: theme.colors.background,
          drawer: Drawer(
            backgroundColor: theme.colors.surface,
            child: SafeArea(child: sidebar),
          ),
          bottomNavigationBar: bottomNavigationBar,
          body: SafeArea(
            child: Column(
              children: [
                Builder(
                  builder: (scaffoldContext) => _DashboardTopBar(
                    title: title,
                    leading: ScCircleIconButton(
                      tooltip: 'Menu',
                      size: 40,
                      icon: const ScIcon(name: 'menu', size: 18),
                      onPressed: () =>
                          Scaffold.of(scaffoldContext).openDrawer(),
                    ),
                    actions: actions,
                  ),
                ),
                Expanded(child: body),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DashboardTopBar extends StatelessWidget {
  const _DashboardTopBar({
    required this.title,
    this.leading,
    this.actions = const [],
  });

  final String title;
  final Widget? leading;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        ScSpacing.md,
        ScSpacing.sm,
        ScSpacing.md,
        ScSpacing.sm,
      ),
      child: Row(
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: ScSpacing.sm),
          ],
          Expanded(
            child: Text(
              title,
              style: theme.typography.headline,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          for (var i = 0; i < actions.length; i++) ...[
            if (i > 0) const SizedBox(width: ScSpacing.xs),
            actions[i],
          ],
        ],
      ),
    );
  }
}

class _DashboardSidebar extends StatelessWidget {
  const _DashboardSidebar({
    required this.brand,
    required this.items,
    required this.currentIndex,
    required this.onSelect,
  });

  final Widget brand;
  final List<ScNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colors.surface,
        border: Border(right: BorderSide(color: theme.colors.divider)),
      ),
      padding: const EdgeInsets.all(ScSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: ScSpacing.xs,
              vertical: ScSpacing.sm,
            ),
            child: brand,
          ),
          const SizedBox(height: ScSpacing.md),
          Expanded(
            child: ListView.separated(
              itemCount: items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 6),
              itemBuilder: (context, i) {
                final item = items[i];
                final selected = i == currentIndex;
                final shape = ScGeometry.squircle(radius: 16);
                final color = selected
                    ? theme.colors.primary
                    : theme.colors.textSecondary;

                return Material(
                  type: MaterialType.transparency,
                  child: InkWell(
                    customBorder: shape,
                    onTap: () => onSelect(i),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: ScSpacing.sm,
                        vertical: 11,
                      ),
                      decoration: ShapeDecoration(
                        color: selected
                            ? theme.colors.surfaceMuted
                            : Colors.transparent,
                        shape: shape,
                      ),
                      child: Row(
                        children: [
                          IconTheme.merge(
                            data: IconThemeData(color: color, size: 19),
                            child: selected
                                ? (item.activeIcon ?? item.icon)
                                : item.icon,
                          ),
                          const SizedBox(width: ScSpacing.sm),
                          Expanded(
                            child: Text(
                              item.label,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.typography.label.copyWith(
                                color: color,
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

