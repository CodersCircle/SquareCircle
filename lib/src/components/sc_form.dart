import 'package:material_ui/material_ui.dart';

import '../foundation/sc_spacing.dart';
import '../responsive/sc_adaptive.dart';
import '../responsive/sc_breakpoints.dart';
import '../theme/sc_theme.dart';
import 'sc_button.dart';

/// Responsive multi-column form container with built-in [Form] validation and
/// adaptive field layout (1 column on mobile, 2 columns on tablet/desktop).
class ScForm extends StatelessWidget {
  const ScForm({
    super.key,
    required this.fields,
    this.formKey,
    this.submitLabel,
    this.onSubmit,
    this.isSubmitting = false,
    this.spacing = ScSpacing.md,
  });

  final GlobalKey<FormState>? formKey;
  final List<Widget> fields;
  final String? submitLabel;
  final VoidCallback? onSubmit;
  final bool isSubmitting;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: ScAdaptiveBuilder(
        builder: (context, screenSize, _) {
          final columns = (screenSize == ScScreenSize.expanded ||
                  screenSize == ScScreenSize.large)
              ? 2
              : 1;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (columns == 1)
                for (var i = 0; i < fields.length; i++) ...[
                  if (i > 0) SizedBox(height: spacing),
                  fields[i],
                ]
              else
                for (var i = 0; i < fields.length; i += 2) ...[
                  if (i > 0) SizedBox(height: spacing),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: fields[i]),
                      SizedBox(width: spacing),
                      Expanded(
                        child: i + 1 < fields.length
                            ? fields[i + 1]
                            : const SizedBox.shrink(),
                      ),
                    ],
                  ),
                ],
              if (submitLabel != null && onSubmit != null) ...[
                SizedBox(height: spacing),
                Align(
                  alignment: Alignment.centerRight,
                  child: ScButton(
                    label: submitLabel!,
                    isLoading: isSubmitting,
                    onPressed: () {
                      if (formKey?.currentState?.validate() ?? true) {
                        onSubmit!();
                      }
                    },
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

/// Validated form field styled in Square Circle's Default squircle language.
class ScFormField extends StatelessWidget {
  const ScFormField({
    super.key,
    required this.label,
    this.hintText,
    this.initialValue,
    this.controller,
    this.validator,
    this.onSaved,
    this.keyboardType,
    this.obscureText = false,
  });

  final String label;
  final String? hintText;
  final String? initialValue;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final FormFieldSetter<String>? onSaved;
  final TextInputType? keyboardType;
  final bool obscureText;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text(label, style: theme.typography.label),
        ),
        TextFormField(
          controller: controller,
          initialValue: controller == null ? initialValue : null,
          validator: validator,
          onSaved: onSaved,
          keyboardType: keyboardType,
          obscureText: obscureText,
          style: theme.typography.body,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: theme.typography.bodyMuted,
            filled: true,
            fillColor: theme.colors.surface,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: ScSpacing.md,
              vertical: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(theme.controlRadius),
              borderSide: theme.hairlineBorder,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(theme.controlRadius),
              borderSide: theme.hairlineBorder,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(theme.controlRadius),
              borderSide: BorderSide(color: theme.colors.primary, width: 1.4),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(theme.controlRadius),
              borderSide: BorderSide(color: theme.colors.error),
            ),
          ),
        ),
      ],
    );
  }
}

