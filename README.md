# Square Circle UI

A modern, zero-config, auto-adaptive Flutter UI component and design system package built around **continuous-corner squircle geometry** (`RoundedSuperellipseBorder`), **Deflat Light & Dark** themes, **soft customizable shadows**, and **HugeIcons** with name-based lookup.

## Features
- **Zero-Config Theming**: Defaults to **Deflat Light** (and automatically adapts to **Deflat Dark**) with zero setup.
- **Signature Squircle Geometry**: Native `RoundedSuperellipseBorder` with concentric inner media radius calculation.
- **Soft, Customizable Shadows**: Built-in elevation presets (`none`, `subtle`, `soft`, `floating`) plus full `List<BoxShadow>` overrides.
- **HugeIcons Integration**: Use `ScIcon(icon: HugeIcons.strokeRoundedHome01)` or `ScIcon(name: 'home', size: 20)` via the extensible `ScIconRegistry`.
- **Auto-Adaptive Layout Engine**: `ScBreakpoints`, `ScAdaptiveBuilder`, `ScAdaptiveMasonryGrid`, and `ScPageContainer` adapt seamlessly across compact phones, large phones, tablets, and desktops with zero overflow.
- **Core Components**: `ScCard`, `ScButton`, `ScCircleIconButton`, `ScInput`, `ScBadge`, `ScFloatingNavBar`, `ScDialog`.

## Quick Start

```yaml
dependencies:
  squarecircle: ^0.1.0
```

```dart
import 'package:flutter/material.dart';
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

See the [`example/`](example/) app for a complete interactive showcase.
