import 'package:material_ui/material_ui.dart';

import '../foundation/sc_geometry.dart';
import '../foundation/sc_shadows.dart';
import '../foundation/sc_spacing.dart';
import '../theme/sc_theme.dart';

/// Squircle text input with Default surface styling, soft elevation, and
/// optional leading/trailing widgets.
class ScInput extends StatelessWidget {
  const ScInput({
    super.key,
    this.controller,
    this.focusNode,
    this.hintText,
    this.labelText,
    this.leading,
    this.trailing,
    this.obscureText = false,
    this.maxLines = 1,
    this.keyboardType,
    this.textInputAction,
    this.onChanged,
    this.onSubmitted,
    this.radius,
    this.elevation = ScElevation.subtle,
    this.shadows,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? hintText;
  final String? labelText;
  final Widget? leading;
  final Widget? trailing;
  final bool obscureText;
  final int maxLines;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final double? radius;
  final ScElevation elevation;
  final List<BoxShadow>? shadows;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final effectiveRadius = radius ?? theme.controlRadius;
    final shape = ScGeometry.squircle(
      radius: effectiveRadius,
      side: theme.hairlineBorder,
    );

    final field = DecoratedBox(
      decoration: ShapeDecoration(
        color: theme.colors.surface,
        shape: shape,
        shadows: shadows ?? theme.shadowsFor(elevation),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: ScSpacing.md,
          vertical: 4,
        ),
        child: Row(
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(width: ScSpacing.sm),
            ],
            Expanded(
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                obscureText: obscureText,
                maxLines: maxLines,
                keyboardType: keyboardType,
                textInputAction: textInputAction,
                onChanged: onChanged,
                onSubmitted: onSubmitted,
                style: theme.typography.body,
                cursorColor: theme.colors.primary,
                decoration: InputDecoration(
                  hintText: hintText,
                  hintStyle: theme.typography.bodyMuted,
                  border: InputBorder.none,
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: ScSpacing.xs),
              trailing!,
            ],
          ],
        ),
      ),
    );

    if (labelText == null) return field;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text(labelText!, style: theme.typography.label),
        ),
        field,
      ],
    );
  }
}
