import 'package:material_ui/material_ui.dart';

import '../foundation/sc_geometry.dart';
import '../foundation/sc_shadows.dart';
import '../foundation/sc_spacing.dart';
import '../icons/sc_icon.dart';
import '../theme/sc_theme.dart';

/// Shows a Square Circle squircle bottom sheet with drag handle and safe area.
Future<T?> showScBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  String? title,
  bool isScrollControlled = true,
}) {
  final theme = ScTheme.of(context);
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: isScrollControlled,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) {
      return SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.only(
            left: ScSpacing.sm,
            right: ScSpacing.sm,
            bottom: MediaQuery.viewInsetsOf(sheetContext).bottom + ScSpacing.sm,
          ),
          child: DecoratedBox(
            decoration: ShapeDecoration(
              color: theme.colors.surfaceElevated,
              shape: ScGeometry.squircle(
                radius: theme.dialogRadius,
                side: theme.hairlineBorder,
              ),
              shadows: theme.shadowsFor(ScElevation.floating),
            ),
            child: Padding(
              padding: const EdgeInsets.all(ScSpacing.lg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: 38,
                      height: 4,
                      decoration: BoxDecoration(
                        color: theme.colors.border,
                        borderRadius: BorderRadius.circular(99),
                      ),
                    ),
                  ),
                  if (title != null) ...[
                    const SizedBox(height: ScSpacing.md),
                    Text(title, style: theme.typography.title),
                  ],
                  const SizedBox(height: ScSpacing.md),
                  builder(sheetContext),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

/// Squircle styled tooltip wrapper.
class ScTooltip extends StatelessWidget {
  const ScTooltip({
    super.key,
    required this.message,
    required this.child,
  });

  final String message;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    return Tooltip(
      message: message,
      decoration: ShapeDecoration(
        color: theme.colors.primary,
        shape: ScGeometry.squircle(radius: 12),
      ),
      textStyle: theme.typography.meta.copyWith(color: theme.colors.onPrimary),
      child: child,
    );
  }
}

/// Notification severity for [ScToast].
enum ScToastType { info, success, warning, error }

/// Displays a floating squircle notification toast via [ScaffoldMessenger].
abstract final class ScToast {
  static void show(
    BuildContext context, {
    required String message,
    ScToastType type = ScToastType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    final theme = ScTheme.of(context);
    final (iconName, accent) = switch (type) {
      ScToastType.info => ('bell', theme.colors.accent),
      ScToastType.success => ('check', theme.colors.success),
      ScToastType.warning => ('alert', theme.colors.warning),
      ScToastType.error => ('alert', theme.colors.error),
    };

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          elevation: 0,
          duration: duration,
          content: DecoratedBox(
            decoration: ShapeDecoration(
              color: theme.colors.surfaceElevated,
              shape: ScGeometry.squircle(radius: 20, side: theme.hairlineBorder),
              shadows: theme.shadowsFor(ScElevation.floating),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: ScSpacing.md,
                vertical: ScSpacing.sm,
              ),
              child: Row(
                children: [
                  ScIcon(name: iconName, size: 18, color: accent),
                  const SizedBox(width: ScSpacing.sm),
                  Expanded(
                    child: Text(
                      message,
                      style: theme.typography.body,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
  }
}

