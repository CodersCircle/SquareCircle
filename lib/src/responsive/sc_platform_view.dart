import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Renders platform-aware UI adaptations across Web, Android, iOS, macOS,
/// Windows, and Linux without importing `dart:io` (100% Web-safe).
class ScPlatformView extends StatelessWidget {
  /// Creates a platform-aware view switcher.
  const ScPlatformView({
    super.key,
    required this.fallback,
    this.web,
    this.android,
    this.ios,
    this.macos,
    this.windows,
    this.linux,
    this.mobile,
    this.desktop,
  });

  /// Default widget used when no more-specific platform slot is provided.
  final Widget fallback;

  /// Widget rendered on Flutter Web (`kIsWeb`).
  final Widget? web;

  /// Widget rendered on Android.
  final Widget? android;

  /// Widget rendered on iOS.
  final Widget? ios;

  /// Widget rendered on macOS.
  final Widget? macos;

  /// Widget rendered on Windows.
  final Widget? windows;

  /// Widget rendered on Linux.
  final Widget? linux;

  /// Shared fallback for Android & iOS.
  final Widget? mobile;

  /// Shared fallback for macOS, Windows & Linux.
  final Widget? desktop;

  /// True when running on a desktop target platform (non-web).
  static bool get isDesktop =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.macOS ||
          defaultTargetPlatform == TargetPlatform.linux);

  /// True when running on a mobile target platform (non-web).
  static bool get isMobile =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  @override
  Widget build(BuildContext context) {
    if (kIsWeb) return web ?? fallback;
    return switch (defaultTargetPlatform) {
      TargetPlatform.android => android ?? mobile ?? fallback,
      TargetPlatform.iOS => ios ?? mobile ?? fallback,
      TargetPlatform.macOS => macos ?? desktop ?? fallback,
      TargetPlatform.windows => windows ?? desktop ?? fallback,
      TargetPlatform.linux => linux ?? desktop ?? fallback,
      TargetPlatform.fuchsia => fallback,
    };
  }
}

