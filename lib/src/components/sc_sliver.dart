import 'package:material_ui/material_ui.dart';

import '../foundation/sc_spacing.dart';
import '../responsive/sc_breakpoints.dart';
import '../theme/sc_theme.dart';

/// Advanced scrollable layout with a pinned/floating Default sliver header,
/// adaptive horizontal padding, and max-width centering.
class ScSliver extends StatelessWidget {
  /// Creates a Square Circle sliver scroll layout.
  const ScSliver({
    super.key,
    required this.slivers,
    this.title,
    this.subtitle,
    this.actions = const [],
    this.pinned = true,
    this.floating = false,
    this.maxWidth = 1200,
    this.controller,
  });

  final List<Widget> slivers;
  final String? title;
  final String? subtitle;
  final List<Widget> actions;
  final bool pinned;
  final bool floating;
  final double maxWidth;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final screenSize = ScBreakpoints.of(context);
    final gutter = ScBreakpoints.pagePadding(screenSize);

    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: CustomScrollView(
            controller: controller,
            slivers: [
              if (title != null || actions.isNotEmpty)
                SliverAppBar(
                  pinned: pinned,
                  floating: floating,
                  elevation: 0,
                  scrolledUnderElevation: 0,
                  backgroundColor: theme.colors.background,
                  surfaceTintColor: Colors.transparent,
                  automaticallyImplyLeading: false,
                  titleSpacing: gutter,
                  title: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (title != null)
                        Text(
                          title!,
                          style: theme.typography.headline,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: theme.typography.meta,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                  actions: [
                    ...actions,
                    SizedBox(width: gutter),
                  ],
                ),
              for (final sliver in slivers)
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: gutter),
                  sliver: sliver,
                ),
              const SliverToBoxAdapter(child: SizedBox(height: ScSpacing.xl)),
            ],
          ),
        ),
      ),
    );
  }
}

