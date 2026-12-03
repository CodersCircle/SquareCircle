import 'package:flutter/widgets.dart';

import 'sc_breakpoints.dart';

/// Centered, max-width constrained adaptive page container with automatic
/// [SafeArea] handling and fluid horizontal gutters.
class ScPageContainer extends StatelessWidget {
  const ScPageContainer({
    super.key,
    required this.child,
    this.maxWidth = 1200,
    this.padding,
    this.useSafeArea = true,
  });

  final Widget child;
  final double maxWidth;
  final EdgeInsetsGeometry? padding;
  final bool useSafeArea;

  @override
  Widget build(BuildContext context) {
    final screenSize = ScBreakpoints.of(context);
    final gutter = ScBreakpoints.pagePadding(screenSize);

    Widget content = Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(
          padding: padding ?? EdgeInsets.symmetric(horizontal: gutter),
          child: child,
        ),
      ),
    );

    if (useSafeArea) {
      content = SafeArea(child: content);
    }

    return content;
  }
}

