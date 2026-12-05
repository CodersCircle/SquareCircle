import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:squarecircle/squarecircle.dart';

void main() {
  group('ScTheme zero-config & switching', () {
    testWidgets('defaults to Default Light with zero configuration', (
      tester,
    ) async {
      late ScThemeData resolved;
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) {
              resolved = ScTheme.of(context);
              return const ScCard(title: 'Zero Config');
            },
          ),
        ),
      );

      expect(resolved.brightness, Brightness.light);
      expect(resolved.colors.background, ScColors.light.background);
      expect(find.text('Zero Config'), findsOneWidget);
    });

    testWidgets('switches to Default Dark when wrapped in ScTheme.dark', (
      tester,
    ) async {
      late ScThemeData resolved;
      await tester.pumpWidget(
        MaterialApp(
          home: ScTheme(
            data: ScThemeData.dark(),
            child: Builder(
              builder: (context) {
                resolved = ScTheme.of(context);
                return const ScCard(title: 'Dark Mode');
              },
            ),
          ),
        ),
      );

      expect(resolved.brightness, Brightness.dark);
      expect(resolved.colors.surface, ScColors.dark.surface);
    });
  });

  group('ScIconRegistry & ScIcon', () {
    test('resolves built-in named icons case-insensitively', () {
      expect(ScIconRegistry.resolve('home'), isNotNull);
      expect(ScIconRegistry.resolve('PIN'), isNotNull);
      expect(ScIconRegistry.resolve('menu'), isNotNull);
      expect(ScIconRegistry.resolve('unknown_icon_xyz'), isNull);
    });

    testWidgets('renders ScIcon by name without error', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Row(
              children: [
                ScIcon(name: 'home'),
                ScIcon(name: 'pin'),
                ScIcon(name: 'nonexistent_fallback'),
              ],
            ),
          ),
        ),
      );
      expect(find.byType(ScIcon), findsNWidgets(3));
    });
  });

  group('Core components & multi-screen zero-overflow', () {
    final screenSizes = <String, Size>{
      'small_phone': const Size(320, 568),
      'large_phone': const Size(430, 932),
      'tablet': const Size(768, 1024),
      'desktop': const Size(1440, 900),
    };

    for (final entry in screenSizes.entries) {
      testWidgets('renders without overflow on ${entry.key} (${entry.value})', (
        tester,
      ) async {
        tester.view.physicalSize = entry.value;
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: ScPageContainer(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const ScInput(
                        hintText: 'Search...',
                        leading: ScIcon(name: 'search', size: 18),
                      ),
                      const SizedBox(height: 16),
                      ScAdaptiveMasonryGrid(
                        staggerOffset: 24,
                        children: [
                          ScCard(
                            meta: 'Monday',
                            metaIcon: const ScIcon(name: 'pin', size: 13),
                            title: 'Healthy 30 Minute Recipes',
                            body: 'Quick and nutritious weekday meals.',
                            onTap: () {},
                          ),
                          ScCard(
                            meta: '9:41 AM',
                            title: 'Mexico City Largest Park',
                            media: Container(
                              height: 100,
                              color: Colors.blueAccent,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      ScButton(
                        label: 'Continue',
                        expanded: true,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: ScFloatingNavBar(
                currentIndex: 0,
                onTap: (_) {},
                items: const [
                  ScNavItem(label: 'Home', icon: ScIcon(name: 'home')),
                  ScNavItem(label: 'Search', icon: ScIcon(name: 'search')),
                ],
              ),
            ),
          ),
        );

        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  });
}
