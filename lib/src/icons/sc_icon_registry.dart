import 'package:hugeicons/hugeicons.dart';

/// Type alias for HugeIcons vector icon data in `hugeicons ^4.4.0`.
typedef ScIconData = List<List<dynamic>>;

/// Tree-shakable, extensible name-based icon registry for [ScIcon].
///
/// Ships with a curated set of essential UI icons so apps stay lightweight,
/// and allows registering any additional [HugeIcons] at runtime via [register]
/// or [registerAll].
abstract final class ScIconRegistry {
  static final Map<String, ScIconData> _registry = {
    'home': HugeIcons.strokeRoundedHome01,
    'search': HugeIcons.strokeRoundedSearch01,
    'menu': HugeIcons.strokeRoundedMenu01,
    'pin': HugeIcons.strokeRoundedPin,
    'add': HugeIcons.strokeRoundedAdd01,
    'close': HugeIcons.strokeRoundedCancel01,
    'settings': HugeIcons.strokeRoundedSettings01,
    'user': HugeIcons.strokeRoundedUser,
    'bell': HugeIcons.strokeRoundedNotification01,
    'sun': HugeIcons.strokeRoundedSun01,
    'moon': HugeIcons.strokeRoundedMoon02,
    'check': HugeIcons.strokeRoundedCheckmarkCircle02,
    'alert': HugeIcons.strokeRoundedAlert02,
    'arrow_right': HugeIcons.strokeRoundedArrowRight01,
    'arrow_left': HugeIcons.strokeRoundedArrowLeft01,
    'edit': HugeIcons.strokeRoundedEdit01,
    'delete': HugeIcons.strokeRoundedDelete01,
    'heart': HugeIcons.strokeRoundedFavourite,
    'star': HugeIcons.strokeRoundedStar,
    'clock': HugeIcons.strokeRoundedClock01,
    'image': HugeIcons.strokeRoundedImage01,
    'folder': HugeIcons.strokeRoundedFolder01,
    'filter': HugeIcons.strokeRoundedFilterHorizontal,
    'share': HugeIcons.strokeRoundedShare01,
  };

  /// Registers a single named HugeIcon (case-insensitive).
  static void register(String name, ScIconData icon) {
    _registry[name.trim().toLowerCase()] = icon;
  }

  /// Registers multiple named HugeIcons at once.
  static void registerAll(Map<String, ScIconData> icons) {
    for (final entry in icons.entries) {
      _registry[entry.key.trim().toLowerCase()] = entry.value;
    }
  }

  /// Resolves an icon by [name], or returns `null` if not registered.
  static ScIconData? resolve(String name) {
    return _registry[name.trim().toLowerCase()];
  }

  /// All currently registered icon names.
  static Iterable<String> get registeredNames => _registry.keys;
}

