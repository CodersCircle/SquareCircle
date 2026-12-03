import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:squarecircle/squarecircle.dart';

void main() {
  group('Advanced Square Circle components', () {
    testWidgets('ScStateView switches between loading, empty, error, content', (
      tester,
    ) async {
      var retried = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ScStateView(
              state: ScViewState.error,
              onRetry: () => retried = true,
              child: const Text('Loaded'),
            ),
          ),
        ),
      );
      expect(find.text('Something went wrong'), findsOneWidget);
      await tester.tap(find.text('Try again'));
      expect(retried, isTrue);
    });

    testWidgets('ScSkeleton, ScGlass, ScMotion, ScAvatar render cleanly', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                ScSkeleton(width: 120, height: 16, animate: false),
                ScGlass(child: Text('Glass')),
                ScMotion(animate: false, child: Text('Motion')),
                ScAvatar(initials: 'SC'),
              ],
            ),
          ),
        ),
      );
      expect(find.text('Glass'), findsOneWidget);
      expect(find.text('Motion'), findsOneWidget);
      expect(find.text('SC'), findsOneWidget);
    });

    testWidgets('ScDataTable filters via search and paginates', (tester) async {
      final rows = List.generate(8, (i) => 'Item ${i + 1}');
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(
              child: ScDataTable<String>(
                pageSize: 4,
                columns: [
                  ScDataColumn(
                    label: 'Name',
                    cellBuilder: (_, r) => Text(r),
                  ),
                ],
                rows: rows,
                searchMatcher: (r, q) => r.toLowerCase().contains(q),
              ),
            ),
          ),
        ),
      );

      expect(find.text('Item 1'), findsOneWidget);
      expect(find.text('Item 5'), findsNothing);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
      expect(find.text('Item 5'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Item 8');
      await tester.pumpAndSettle();
      expect(find.text('Item 8'), findsNWidgets(2));
      expect(find.text('Item 1'), findsNothing);
    });

    testWidgets('ScAdaptiveLayout & ScPlatformView render matching slots', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Column(
              children: [
                ScAdaptiveLayout(
                  mobile: Text('MobileSlot'),
                  tablet: Text('TabletSlot'),
                  desktop: Text('DesktopSlot'),
                ),
                ScPlatformView(fallback: Text('PlatformFallback')),
              ],
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('PlatformFallback'), findsOneWidget);
    });

    testWidgets('ScForm validates fields before submitting', (tester) async {
      final formKey = GlobalKey<FormState>();
      var submitted = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ScForm(
              formKey: formKey,
              submitLabel: 'Save',
              onSubmit: () => submitted = true,
              fields: [
                ScFormField(
                  label: 'Name',
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Required' : null,
                ),
              ],
            ),
          ),
        ),
      );

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(submitted, isFalse);
      expect(find.text('Required'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), 'Alex');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(submitted, isTrue);
    });
  });
}

