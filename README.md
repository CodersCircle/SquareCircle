# Square Circle UI

[![pub package](https://img.shields.io/pub/v/squarecircle.svg)](https://pub.dev/packages/squarecircle)
[![pub points](https://img.shields.io/pub/points/squarecircle)](https://pub.dev/packages/squarecircle/score)
[![License: BSD-3-Clause](https://img.shields.io/badge/License-BSD_3--Clause-blue.svg)](https://github.com/CodersCircle/SquareCircle/blob/main/LICENSE)
[![Flutter](https://img.shields.io/badge/Platform-Flutter-02569B?logo=flutter)](https://flutter.dev)

A modern, zero-config, auto-adaptive Flutter UI component and design system package built around **continuous-corner squircle geometry** (`RoundedSuperellipseBorder`), **Default Light & Dark** themes, **soft customizable shadows**, and **HugeIcons** with name-based lookup.

## Preview

| Default Light | Default Dark | Components |
| :---: | :---: | :---: |
| <img src="https://raw.githubusercontent.com/CodersCircle/SquareCircle/main/screenshots/light_cards.png?v=2" width="240" alt="Default Light Cards" /> | <img src="https://raw.githubusercontent.com/CodersCircle/SquareCircle/main/screenshots/dark_cards.png?v=2" width="240" alt="Default Dark Cards" /> | <img src="https://raw.githubusercontent.com/CodersCircle/SquareCircle/main/screenshots/components.png?v=2" width="240" alt="Square Circle Components" /> |

## Features
- **Zero-Config Theming**: Defaults to **Default Light** (and automatically adapts to **Default Dark**) with zero setup.
- **Signature Squircle Geometry**: Native `RoundedSuperellipseBorder` with concentric inner media radius calculation.
- **Soft, Customizable Shadows**: Built-in elevation presets (`none`, `subtle`, `soft`, `floating`) plus full `List<BoxShadow>` overrides.
- **HugeIcons Integration**: Use `ScIcon(icon: HugeIcons.strokeRoundedHome01)` or `ScIcon(name: 'home', size: 20)` via the extensible `ScIconRegistry`.
- **Auto-Adaptive Layout Engine**: `ScBreakpoints`, `ScAdaptiveBuilder`, `ScAdaptiveLayout`, `ScAdaptiveMasonryGrid`, `ScPageContainer`, and `ScPlatformView` adapt seamlessly across phones, tablets, and desktops with zero overflow.
- **Complete Component Suite**: `ScCard`, `ScButton`, `ScCircleIconButton`, `ScInput`, `ScForm`, `ScBadge`, `ScAvatar`, `ScImage`, `ScFloatingNavBar`, `ScDialog`, `showScBottomSheet`, `ScTooltip`, `ScToast`, `ScStateView`, `ScSkeleton`, `ScGlass`, `ScMotion`, `ScSliver`, `ScDataTable`, `ScDashboard`.

## Quick Start

```yaml
dependencies:
  squarecircle: ^0.1.2
```

```dart
import 'package:material_ui/material_ui.dart';
import 'package:squarecircle/squarecircle.dart';

class NotesScreen extends StatelessWidget {
  const NotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ScTheme.of(context).colors.background,
      body: ScPageContainer(
        child: ScAdaptiveMasonryGrid(
          staggerOffset: 28,
          children: [
            ScCard(
              meta: 'Monday',
              metaIcon: const ScIcon(name: 'pin', size: 13),
              title: 'Healthy 30 Minute Recipes',
              body: 'You can prepare a variety of healthy and satisfying meals in under 30 minutes.',
              onTap: () {},
            ),
            ScCard(
              meta: '9:41 AM',
              title: 'Mexico City Largest Park',
              media: Container(height: 110, color: const Color(0xFFD6E4F0)),
            ),
          ],
        ),
      ),
    );
  }
}
```

## Customizing Theme & Icons

```dart
// Register additional HugeIcons by name
ScIconRegistry.register('rocket', HugeIcons.strokeRoundedRocket01);

// Wrap with custom ScTheme (optional)
ScTheme(
  data: ScThemeData.dark(cardRadius: 28),
  child: const MyApp(),
);
```

See the [`example/`](example/) Playground app and [`admin_panel/`](admin_panel/) showcase for complete interactive demos.
