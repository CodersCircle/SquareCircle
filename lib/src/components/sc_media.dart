import 'package:material_ui/material_ui.dart';

import '../foundation/sc_geometry.dart';
import '../foundation/sc_spacing.dart';
import '../icons/sc_icon.dart';
import '../theme/sc_theme.dart';

/// Circular or squircle user avatar with graceful initials fallback.
class ScAvatar extends StatelessWidget {
  const ScAvatar({
    super.key,
    this.image,
    this.initials,
    this.size = 42,
    this.isSquircle = false,
    this.backgroundColor,
  });

  final ImageProvider? image;
  final String? initials;
  final double size;
  final bool isSquircle;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final shape = isSquircle
        ? ScGeometry.squircle(radius: size * 0.34, side: theme.hairlineBorder)
        : ScGeometry.circle(side: theme.hairlineBorder);

    return Semantics(
      image: true,
      label: initials != null ? 'Avatar $initials' : 'Avatar',
      child: SizedBox.square(
        dimension: size,
        child: ClipPath(
          clipper: ShapeBorderClipper(shape: shape),
          child: DecoratedBox(
            decoration: ShapeDecoration(
              color: backgroundColor ?? theme.colors.surfaceMuted,
              shape: shape,
            ),
            child: image != null
                ? Image(
                    image: image!,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => _fallback(theme),
                  )
                : _fallback(theme),
          ),
        ),
      ),
    );
  }

  Widget _fallback(dynamic theme) {
    if (initials != null && initials!.trim().isNotEmpty) {
      return Center(
        child: Text(
          initials!.trim().toUpperCase(),
          style: theme.typography.label.copyWith(fontSize: size * 0.36),
          maxLines: 1,
        ),
      );
    }
    return Center(child: ScIcon(name: 'user', size: size * 0.48));
  }
}

/// Squircle-clipped image with built-in loading and error fallback handling.
class ScImage extends StatelessWidget {
  const ScImage({
    super.key,
    required this.image,
    this.width,
    this.height,
    this.radius = ScRadii.lg,
    this.fit = BoxFit.cover,
    this.semanticLabel,
  });

  final ImageProvider image;
  final double? width;
  final double? height;
  final double radius;
  final BoxFit fit;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final shape = ScGeometry.squircle(radius: radius);

    return ClipPath(
      clipper: ShapeBorderClipper(shape: shape),
      child: SizedBox(
        width: width,
        height: height,
        child: Image(
          image: image,
          fit: fit,
          semanticLabel: semanticLabel,
          frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
            if (wasSynchronouslyLoaded || frame != null) return child;
            return ColoredBox(color: theme.colors.surfaceMuted);
          },
          errorBuilder: (_, _, _) => ColoredBox(
            color: theme.colors.surfaceMuted,
            child: Center(
              child: ScIcon(
                name: 'image',
                size: 24,
                color: theme.colors.textMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

