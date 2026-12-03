import 'package:flutter/widgets.dart';

import 'sc_adaptive.dart';
import 'sc_breakpoints.dart';

/// Declarative responsive layout switcher that renders the best-matching slot
/// for the current constraint width (`compact`, `medium`, `expanded`, `large`).
///
/// Falls back cleanly from larger to smaller slots (or `mobile` -> `tablet` ->
/// `desktop`) so you only supply the breakpoints that actually differ.
class ScAdaptiveLayout extends StatelessWidget {
  /// Creates an adaptive layout switcher.
  const ScAdaptiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
    this.compact,
    this.transitionDuration = const Duration(milliseconds: 180),
  });

  /// Optional layout for very small phones (`< 360dp`). Falls back to [mobile].
  final Widget? compact;

  /// Default mobile layout (`360dp – 599dp`), also used as the base fallback.
  final Widget mobile;

  /// Optional tablet layout (`600dp – 1023dp`). Falls back to [mobile].
  final Widget? tablet;

  /// Optional desktop layout (`>= 1024dp`). Falls back to [tablet] or [mobile].
  final Widget? desktop;

  /// Cross-fade duration when switching between breakpoints.
  final Duration transitionDuration;

  @override
  Widget build(BuildContext context) {
    return ScAdaptiveBuilder(
      builder: (context, screenSize, _) {
        final child = switch (screenSize) {
          ScScreenSize.compact => compact ?? mobile,
          ScScreenSize.medium => mobile,
          ScScreenSize.expanded => tablet ?? mobile,
          ScScreenSize.large => desktop ?? tablet ?? mobile,
        };
        if (transitionDuration == Duration.zero) return child;
        return AnimatedSwitcher(
          duration: transitionDuration,
          child: KeyedSubtree(
            key: ValueKey(screenSize),
            child: child,
          ),
        );
      },
    );
  }
}

