import 'package:material_ui/material_ui.dart';

import 'sc_theme_data.dart';

/// Provides [ScThemeData] to descendant Square Circle UI widgets.
///
/// **Zero-config support**: You do not need to wrap your app in [ScTheme] to
/// use Square Circle UI components. When no [ScTheme] ancestor is found,
/// [ScTheme.of] automatically resolves Default Light or Default Dark based on
/// the surrounding Material [Theme] brightness or system brightness.
class ScTheme extends InheritedTheme {
  const ScTheme({
    super.key,
    required this.data,
    required super.child,
  });

  final ScThemeData data;

  static final ScThemeData _defaultLight = ScThemeData.light();
  static final ScThemeData _defaultDark = ScThemeData.dark();

  /// Resolves the nearest [ScThemeData], or automatically falls back to
  /// Default Light / Default Dark with zero configuration.
  static ScThemeData of(BuildContext context) {
    final inherited = context.dependOnInheritedWidgetOfExactType<ScTheme>();
    if (inherited != null) return inherited.data;

    final brightness = Theme.of(context).brightness;
    return brightness == Brightness.dark ? _defaultDark : _defaultLight;
  }

  @override
  bool updateShouldNotify(ScTheme oldWidget) => data != oldWidget.data;

  @override
  Widget wrap(BuildContext context, Widget child) {
    return ScTheme(data: data, child: child);
  }
}
