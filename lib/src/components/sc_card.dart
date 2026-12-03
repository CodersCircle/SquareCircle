import 'package:material_ui/material_ui.dart';

import '../foundation/sc_geometry.dart';
import '../foundation/sc_shadows.dart';
import '../foundation/sc_spacing.dart';
import '../responsive/sc_breakpoints.dart';
import '../theme/sc_theme.dart';

/// Signature **Squircle Card** of Square Circle UI.
///
/// Features continuous-corner superellipse geometry, soft subtle elevation
/// (with full custom shadow support), hairline border, and concentric inner
/// media clipping.
class ScCard extends StatelessWidget {
  const ScCard({
    super.key,
    this.meta,
    this.metaIcon,
    this.title,
    this.body,
    this.media,
    this.child,
    this.padding,
    this.radius,
    this.backgroundColor,
    this.borderSide,
    this.elevation,
    this.shadows,
    this.onTap,
    this.titleMaxLines = 3,
    this.bodyMaxLines = 5,
  });

  /// Optional muted metadata label at the top of the card (e.g. `Monday`, `9:41 AM`).
  final String? meta;

  /// Optional leading icon beside [meta] (e.g. `ScIcon(name: 'pin', size: 13)`).
  final Widget? metaIcon;

  /// Bold card heading.
  final String? title;

  /// Muted body copy below [title].
  final String? body;

  /// Optional media widget (image, chart, etc.) clipped to a concentric inner squircle.
  final Widget? media;

  /// Optional custom child. When provided alongside structured fields, renders
  /// below them; when provided alone, renders as the card's sole content.
  final Widget? child;

  /// Inner padding. Defaults to adaptive [ScBreakpoints.cardPadding].
  final EdgeInsetsGeometry? padding;

  /// Squircle corner radius. Defaults to `ScTheme.of(context).cardRadius`.
  final double? radius;

  /// Surface background color. Defaults to `ScTheme.of(context).colors.surface`.
  final Color? backgroundColor;

  /// Hairline border override.
  final BorderSide? borderSide;

  /// Soft elevation preset. Ignored if [shadows] is provided.
  final ScElevation? elevation;

  /// Custom [BoxShadow] list overriding [elevation] and theme defaults.
  final List<BoxShadow>? shadows;

  /// Optional tap callback with squircle-clipped ripple feedback.
  final VoidCallback? onTap;

  final int titleMaxLines;
  final int bodyMaxLines;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final screenSize = ScBreakpoints.of(context);
    final effectiveRadius = radius ?? theme.cardRadius;
    final defaultInset = ScBreakpoints.cardPadding(screenSize);
    final effectivePadding = padding ?? EdgeInsets.all(defaultInset);
    final effectiveShadows = shadows ??
        theme.customCardShadows ??
        theme.shadowsFor(elevation ?? theme.cardElevation);
    final shape = ScGeometry.squircle(
      radius: effectiveRadius,
      side: borderSide ?? theme.hairlineBorder,
    );

    final innerMediaRadius = ScRadii.concentric(effectiveRadius, defaultInset * 0.65);

    final hasStructured =
        meta != null || metaIcon != null || title != null || body != null || media != null;

    Widget content;
    if (!hasStructured && child != null) {
      content = child!;
    } else {
      content = Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (meta != null || metaIcon != null) ...[
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (metaIcon != null) ...[
                  metaIcon!,
                  const SizedBox(width: 5),
                ],
                if (meta != null)
                  Flexible(
                    child: Text(
                      meta!,
                      style: theme.typography.meta,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: ScSpacing.xs),
          ],
          if (title != null) ...[
            Text(
              title!,
              style: theme.typography.cardTitle,
              maxLines: titleMaxLines,
              overflow: TextOverflow.ellipsis,
            ),
            if (body != null || media != null || child != null)
              const SizedBox(height: ScSpacing.xs),
          ],
          if (body != null) ...[
            Text(
              body!,
              style: theme.typography.bodyMuted,
              maxLines: bodyMaxLines,
              overflow: TextOverflow.ellipsis,
            ),
            if (media != null || child != null)
              const SizedBox(height: ScSpacing.sm),
          ],
          if (media != null) ...[
            ClipPath(
              clipper: ShapeBorderClipper(
                shape: ScGeometry.squircle(radius: innerMediaRadius),
              ),
              child: media!,
            ),
            if (child != null) const SizedBox(height: ScSpacing.sm),
          ],
          ?child,
        ],
      );
    }

    Widget cardBody = Padding(padding: effectivePadding, child: content);

    if (onTap != null) {
      cardBody = Material(
        type: MaterialType.transparency,
        child: InkWell(
          customBorder: shape,
          onTap: onTap,
          child: cardBody,
        ),
      );
    }

    return DecoratedBox(
      decoration: ShapeDecoration(
        color: backgroundColor ?? theme.colors.surface,
        shape: shape,
        shadows: effectiveShadows,
      ),
      child: cardBody,
    );
  }
}
