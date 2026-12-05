import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:squarecircle/squarecircle.dart';

void main() => runApp(const SquareCircleShowcaseApp());

enum _PreviewViewport { full, mobile, tablet }

class SquareCircleShowcaseApp extends StatefulWidget {
  const SquareCircleShowcaseApp({super.key});

  @override
  State<SquareCircleShowcaseApp> createState() =>
      _SquareCircleShowcaseAppState();
}

class _SquareCircleShowcaseAppState extends State<SquareCircleShowcaseApp> {
  bool _isDark = false;
  int _section = 0;
  double _cardRadius = ScRadii.card;
  ScElevation _elevation = ScElevation.subtle;
  _PreviewViewport _viewport = _PreviewViewport.full;
  String _iconQuery = '';
  ScViewState _demoState = ScViewState.content;

  static const _sections = [
    ScNavItem(label: 'Cards & Grid', icon: ScIcon(name: 'home')),
    ScNavItem(label: 'Controls', icon: ScIcon(name: 'edit')),
    ScNavItem(label: 'States & Motion', icon: ScIcon(name: 'clock')),
    ScNavItem(label: 'Data Table', icon: ScIcon(name: 'folder')),
    ScNavItem(label: 'Icons Explorer', icon: ScIcon(name: 'star')),
  ];

  String get _generatedCode => switch (_section) {
        0 => '''ScCard(
  radius: ${_cardRadius.round()},
  elevation: ScElevation.${_elevation.name},
  meta: 'Monday',
  metaIcon: const ScIcon(name: 'pin', size: 13),
  title: 'Healthy 30 Minute Recipes',
  body: 'Prepare healthy meals in under 30 minutes.',
)''',
        1 => '''ScButton(
  label: 'Primary Action',
  leading: const ScIcon(name: 'add', size: 16),
  onPressed: () {},
)''',
        2 => '''ScStateView(
  state: ScViewState.${_demoState.name},
  onRetry: () {},
  child: const ScGlass(child: Text('Loaded')),
)''',
        3 => '''ScDataTable<Map<String, String>>(
  columns: columns,
  rows: rows,
  searchMatcher: (row, q) => row['name']!.toLowerCase().contains(q),
)''',
        _ => '''const ScIcon(name: 'home', size: 22)''',
      };

  @override
  Widget build(BuildContext context) {
    final scTheme = _isDark
        ? ScThemeData.dark(cardRadius: _cardRadius, cardElevation: _elevation)
        : ScThemeData.light(cardRadius: _cardRadius, cardElevation: _elevation);

    return MaterialApp(
      title: 'Square Circle Playground',
      debugShowCheckedModeBanner: false,
      theme: scTheme.toMaterialTheme(),
      home: ScTheme(
        data: scTheme,
        child: Builder(
          builder: (context) => ScDashboard(
            title: 'Square Circle Playground',
            brand: Row(
              children: [
                const ScIcon(name: 'star', size: 22),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Square Circle',
                    style: ScTheme.of(context).typography.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            items: _sections,
            currentIndex: _section,
            onSelect: (i) => setState(() => _section = i),
            bottomNavigationBar: ScFloatingNavBar(
              currentIndex: switch (_section) {
                0 => 0,
                1 => 1,
                2 => 2,
                4 => 3,
                _ => 0,
              },
              onTap: (navIdx) => setState(() {
                _section = switch (navIdx) {
                  0 => 0,
                  1 => 1,
                  2 => 2,
                  _ => 4,
                };
              }),
              items: const [
                ScNavItem(label: 'Cards', icon: ScIcon(name: 'home')),
                ScNavItem(label: 'Controls', icon: ScIcon(name: 'edit')),
                ScNavItem(label: 'States', icon: ScIcon(name: 'clock')),
                ScNavItem(label: 'Icons', icon: ScIcon(name: 'star')),
              ],
            ),
            actions: [
              ScCircleIconButton(
                tooltip: 'Toggle Light / Dark',
                size: 40,
                icon: ScIcon(name: _isDark ? 'sun' : 'moon', size: 18),
                onPressed: () => setState(() => _isDark = !_isDark),
              ),
              ScCircleIconButton(
                tooltip: 'Copy Dart Code',
                size: 40,
                icon: const ScIcon(name: 'share', size: 18),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: _generatedCode));
                  ScToast.show(
                    context,
                    message: 'Copied Dart snippet to clipboard',
                    type: ScToastType.success,
                  );
                },
              ),
            ],
            body: _PlaygroundBody(
              section: _section,
              cardRadius: _cardRadius,
              elevation: _elevation,
              viewport: _viewport,
              iconQuery: _iconQuery,
              demoState: _demoState,
              generatedCode: _generatedCode,
              onRadiusChanged: (v) => setState(() => _cardRadius = v),
              onElevationChanged: (v) => setState(() => _elevation = v),
              onViewportChanged: (v) => setState(() => _viewport = v),
              onIconQueryChanged: (v) => setState(() => _iconQuery = v),
              onDemoStateChanged: (v) => setState(() => _demoState = v),
            ),
          ),
        ),
      ),
    );
  }
}

class _PlaygroundBody extends StatelessWidget {
  const _PlaygroundBody({
    required this.section,
    required this.cardRadius,
    required this.elevation,
    required this.viewport,
    required this.iconQuery,
    required this.demoState,
    required this.generatedCode,
    required this.onRadiusChanged,
    required this.onElevationChanged,
    required this.onViewportChanged,
    required this.onIconQueryChanged,
    required this.onDemoStateChanged,
  });

  final int section;
  final double cardRadius;
  final ScElevation elevation;
  final _PreviewViewport viewport;
  final String iconQuery;
  final ScViewState demoState;
  final String generatedCode;
  final ValueChanged<double> onRadiusChanged;
  final ValueChanged<ScElevation> onElevationChanged;
  final ValueChanged<_PreviewViewport> onViewportChanged;
  final ValueChanged<String> onIconQueryChanged;
  final ValueChanged<ScViewState> onDemoStateChanged;

  @override
  Widget build(BuildContext context) {
    final theme = ScTheme.of(context);
    final previewWidth = switch (viewport) {
      _PreviewViewport.full => double.infinity,
      _PreviewViewport.mobile => 375.0,
      _PreviewViewport.tablet => 720.0,
    };

    return SingleChildScrollView(
      padding: const EdgeInsets.all(ScSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ScCard(
            child: Wrap(
              spacing: ScSpacing.md,
              runSpacing: ScSpacing.sm,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Viewport:', style: theme.typography.meta),
                    const SizedBox(width: 8),
                    for (final vp in _PreviewViewport.values) ...[
                      ScBadge(
                        label: vp.name.toUpperCase(),
                        backgroundColor: viewport == vp
                            ? theme.colors.primary
                            : theme.colors.surfaceMuted,
                        foregroundColor: viewport == vp
                            ? theme.colors.onPrimary
                            : theme.colors.textSecondary,
                        onTap: () => onViewportChanged(vp),
                      ),
                      const SizedBox(width: 6),
                    ],
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Radius: ${cardRadius.round()}',
                      style: theme.typography.meta,
                    ),
                    SizedBox(
                      width: 120,
                      child: Slider(
                        value: cardRadius,
                        min: 12,
                        max: 40,
                        onChanged: onRadiusChanged,
                      ),
                    ),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Shadow:', style: theme.typography.meta),
                    const SizedBox(width: 8),
                    for (final el in ScElevation.values) ...[
                      ScBadge(
                        label: el.name,
                        backgroundColor: elevation == el
                            ? theme.colors.accent
                            : theme.colors.surfaceMuted,
                        foregroundColor: elevation == el
                            ? theme.colors.onAccent
                            : theme.colors.textSecondary,
                        onTap: () => onElevationChanged(el),
                      ),
                      const SizedBox(width: 4),
                    ],
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: ScSpacing.md),
          Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: previewWidth),
              child: _buildPreview(context),
            ),
          ),
          const SizedBox(height: ScSpacing.md),
          ScCard(
            meta: 'GENERATED DART',
            child: SelectableText(
              generatedCode,
              style: theme.typography.body.copyWith(fontFamily: 'monospace'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreview(BuildContext context) {
    final theme = ScTheme.of(context);
    return switch (section) {
      0 => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _FeaturedBannerCard(
              title: 'Square Circle UI',
              subtitle:
                  'Continuous-corner squircle cards with rich gradients & soft elevation.',
              ctaLabel: 'Explore Now',
            ),
            const SizedBox(height: ScSpacing.md),
            ScAdaptiveMasonryGrid(
              staggerOffset: 24,
              children: [
                ScMotion(
                  child: ScCard(
                    meta: 'Monday',
                    metaIcon: ScIcon(
                      name: 'pin',
                      size: 13,
                      color: theme.colors.textMuted,
                    ),
                    title: 'Healthy 30 Minute Recipes',
                    body:
                        'Prepare a variety of healthy and satisfying meals in under 30 minutes.',
                    onTap: () {},
                  ),
                ),
                ScMotion(
                  delay: const Duration(milliseconds: 60),
                  child: ScCard(
                    meta: '9:41 AM',
                    title: 'Mexico City Largest Park',
                    media: Image.asset(
                      'assets/images/mexico_park.jpg',
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    onTap: () {},
                  ),
                ),
              ],
            ),
          ],
        ),
      1 => ScCard(
          title: 'Controls & Overlays',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ScInput(
                labelText: 'Email',
                hintText: 'you@example.com',
                leading: ScIcon(name: 'user', size: 18),
              ),
              const SizedBox(height: ScSpacing.md),
              Wrap(
                spacing: ScSpacing.xs,
                runSpacing: ScSpacing.xs,
                children: [
                  ScButton(
                    label: 'Show Toast',
                    onPressed: () => ScToast.show(
                      context,
                      message: 'Saved changes successfully',
                      type: ScToastType.success,
                    ),
                  ),
                  ScButton(
                    label: 'Bottom Sheet',
                    variant: ScButtonVariant.surface,
                    onPressed: () => showScBottomSheet<void>(
                      context: context,
                      title: 'Quick Actions',
                      builder: (_) => const Text(
                        'Squircle bottom sheet with automatic safe area.',
                      ),
                    ),
                  ),
                  const ScAvatar(initials: 'SC'),
                ],
              ),
            ],
          ),
        ),
      2 => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final st in ScViewState.values)
                  ScBadge(
                    label: st.name.toUpperCase(),
                    backgroundColor: demoState == st
                        ? theme.colors.primary
                        : theme.colors.surfaceMuted,
                    foregroundColor: demoState == st
                        ? theme.colors.onPrimary
                        : theme.colors.textSecondary,
                    onTap: () => onDemoStateChanged(st),
                  ),
              ],
            ),
            const SizedBox(height: ScSpacing.md),
            ScStateView(
              state: demoState,
              loading: const ScCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ScSkeleton(width: 120, height: 14),
                    SizedBox(height: 10),
                    ScSkeleton(height: 20),
                    SizedBox(height: 8),
                    ScSkeleton(width: 220, height: 14),
                  ],
                ),
              ),
              onRetry: () => onDemoStateChanged(ScViewState.content),
              child: ScGlass(
                child: Row(
                  children: [
                    const ScIcon(name: 'check', size: 22),
                    const SizedBox(width: ScSpacing.sm),
                    Expanded(
                      child: Text(
                        'ScGlass surface with backdrop blur and ScStateView.',
                        style: theme.typography.body,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      3 => ScDataTable<Map<String, String>>(
          columns: [
            ScDataColumn(
              label: 'Component',
              flex: 2,
              cellBuilder: (_, r) => Text(r['name']!),
            ),
            ScDataColumn(
              label: 'Category',
              cellBuilder: (_, r) => ScBadge(label: r['cat']!),
            ),
            ScDataColumn(
              label: 'Status',
              numeric: true,
              cellBuilder: (_, r) => Text(r['status']!),
            ),
          ],
          rows: const [
            {'name': 'ScCard', 'cat': 'Surface', 'status': 'Stable'},
            {'name': 'ScDataTable', 'cat': 'Data', 'status': 'Stable'},
            {'name': 'ScGlass', 'cat': 'Visual', 'status': 'Stable'},
            {'name': 'ScDashboard', 'cat': 'Layout', 'status': 'Stable'},
          ],
          searchMatcher: (r, q) =>
              r['name']!.toLowerCase().contains(q) ||
              r['cat']!.toLowerCase().contains(q),
        ),
      _ => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ScInput(
              hintText: 'Search HugeIcons by name...',
              leading: const ScIcon(name: 'search', size: 18),
              onChanged: onIconQueryChanged,
            ),
            const SizedBox(height: ScSpacing.md),
            Wrap(
              spacing: ScSpacing.sm,
              runSpacing: ScSpacing.sm,
              children: [
                for (final name in ScIconRegistry.registeredNames.where(
                  (n) => n.contains(iconQuery.trim().toLowerCase()),
                ))
                  ScCard(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 12,
                    ),
                    onTap: () {
                      Clipboard.setData(
                        ClipboardData(text: "ScIcon(name: '$name')"),
                      );
                      ScToast.show(
                        context,
                        message: "Copied ScIcon(name: '$name')",
                        type: ScToastType.info,
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ScIcon(name: name, size: 22),
                        const SizedBox(height: 6),
                        Text(name, style: theme.typography.meta),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
    };
  }
}

class SutikaColors {
  static const Color magentaBloom = Color(0xFFD92B68);

  static ShapeBorder squircle(double radius) =>
      ScGeometry.squircle(radius: radius);
}

class _BannerData {
  const _BannerData({
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    this.imageUrl,
  });

  final String title;
  final String subtitle;
  final String ctaLabel;
  final String? imageUrl;
}

class _FeaturedBannerCard extends StatelessWidget {
  const _FeaturedBannerCard({
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    this.imageUrl,
  });

  final String title;
  final String subtitle;
  final String ctaLabel;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final banner = _BannerData(
      title: title,
      subtitle: subtitle,
      ctaLabel: ctaLabel,
      imageUrl: imageUrl,
    );
    return Container(
      decoration: ShapeDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFD92B68), Color(0xFF9F1239)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        shape: SutikaColors.squircle(48),
        shadows: [
          BoxShadow(
            color: SutikaColors.magentaBloom.withValues(alpha: 0.22),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          if (banner.imageUrl != null)
            Positioned.fill(
              child: Image.network(
                banner.imageUrl!,
                fit: BoxFit.cover,
                color: Colors.black.withValues(alpha: 0.28),
                colorBlendMode: BlendMode.darken,
                errorBuilder: (_, _, _) => const SizedBox.shrink(),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  banner.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  banner.subtitle,
                  style: TextStyle(
                    fontSize: 12.5,
                    color: Colors.white.withValues(alpha: 0.92),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: SutikaColors.squircle(26),
                  ),
                  child: Text(
                    banner.ctaLabel,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: SutikaColors.magentaBloom,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
