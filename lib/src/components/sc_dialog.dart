import 'package:material_ui/material_ui.dart';

import '../foundation/sc_geometry.dart';
import '../foundation/sc_shadows.dart';
import '../foundation/sc_spacing.dart';
import '../theme/sc_theme.dart';

/// Squircle modal dialog with responsive max-width constraints and soft
/// floating elevation.
class ScDialog extends StatelessWidget {
  const ScDialog({
    super.key,
    this.title,
    this.message,
    this.content,
    this.actions = const [],
    this.maxWidth = 420,
    this.radius,
  });

  final String? title;
  final String? message;
  final Widget? content;
  final List<Widget> actions;
  final double maxWidth;
  final double? radius;

  /// Shows an [ScDialog] with standard barrier styling.
  static Future<T?> show<T>({
    required BuildContext context,
    String? title,
    String? message,
    Widget? content,
    List<Widget> actions = const [],
    bool barrierDismissible = true,
  }) {
    return showDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (_) => ScDialog(
        title: title,
        message: message,
        content: content,
        actions: actions,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final shape = ScGeometry.squircle(
      radius: radius ?? theme.dialogRadius,
      side: theme.hairlineBorder,
    );

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: DecoratedBox(
          decoration: ShapeDecoration(
            color: theme.colors.surfaceElevated,
            shape: shape,
            shadows: theme.shadowsFor(ScElevation.floating),
          ),
          child: Padding(
            padding: const EdgeInsets.all(ScSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) ...[
                  Text(title!, style: theme.typography.headline),
                  const SizedBox(height: ScSpacing.xs),
                ],
                if (message != null) ...[
                  Text(message!, style: theme.typography.bodyMuted),
                  const SizedBox(height: ScSpacing.md),
                ],
                if (content != null) ...[
                  content!,
                  const SizedBox(height: ScSpacing.md),
                ],
                if (actions.isNotEmpty)
                  Wrap(
                    alignment: WrapAlignment.end,
                    spacing: ScSpacing.xs,
                    runSpacing: ScSpacing.xs,
                    children: actions,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
