import 'package:flutter/widgets.dart';

import 'sc_breakpoints.dart';

/// Resolves a responsive value [T] based on the current [ScScreenSize].
T scResponsiveValue<T>(
  BuildContext context, {
  required T medium,
  T? compact,
  T? expanded,
  T? large,
}) {
  final size = ScBreakpoints.of(context);
  return switch (size) {
    ScScreenSize.compact => compact ?? medium,
    ScScreenSize.medium => medium,
    ScScreenSize.expanded => expanded ?? medium,
    ScScreenSize.large => large ?? expanded ?? medium,
  };
}

/// Builds responsive UI using actual parent constraints via [LayoutBuilder]
/// (not just full window width), preventing overflow inside nested panes.
class ScAdaptiveBuilder extends StatelessWidget {
  const ScAdaptiveBuilder({
    super.key,
    required this.builder,
  });

  final Widget Function(
    BuildContext context,
    ScScreenSize screenSize,
    BoxConstraints constraints,
  ) builder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.hasBoundedWidth
            ? constraints.maxWidth
            : MediaQuery.sizeOf(context).width;
        final size = ScBreakpoints.fromWidth(width);
        return builder(context, size, constraints);
      },
    );
  }
}

/// Auto-adaptive masonry/staggered column grid that distributes [children]
/// evenly across responsive columns with zero fixed widths and zero overflow.
class ScAdaptiveMasonryGrid extends StatelessWidget {
  const ScAdaptiveMasonryGrid({
    super.key,
    required this.children,
    this.columns,
    this.spacing,
    this.runSpacing,
    this.staggerOffset = 0,
  });

  final List<Widget> children;

  /// Optional explicit column count. When null, adapts automatically to width
  /// and orientation.
  final int? columns;

  /// Horizontal gap between columns. Defaults to adaptive [ScBreakpoints.gridGap].
  final double? spacing;

  /// Vertical gap between cards. Defaults to [spacing].
  final double? runSpacing;

  /// Optional vertical stagger offset applied to odd columns (e.g. `28` to
  /// match the staggered editorial layout in the reference design).
  final double staggerOffset;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();

    return ScAdaptiveBuilder(
      builder: (context, screenSize, constraints) {
        final orientation = MediaQuery.orientationOf(context);
        final colCount = (columns ??
                ScBreakpoints.gridColumns(screenSize, orientation: orientation))
            .clamp(1, 6);
        final gap = spacing ?? ScBreakpoints.gridGap(screenSize);
        final vGap = runSpacing ?? gap;

        final buckets = List.generate(colCount, (_) => <Widget>[]);
        for (var i = 0; i < children.length; i++) {
          buckets[i % colCount].add(children[i]);
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var col = 0; col < colCount; col++) ...[
              if (col > 0) SizedBox(width: gap),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (staggerOffset > 0 && col.isOdd && colCount > 1)
                      SizedBox(height: staggerOffset),
                    for (var i = 0; i < buckets[col].length; i++) ...[
                      if (i > 0) SizedBox(height: vGap),
                      buckets[col][i],
                    ],
                  ],
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

