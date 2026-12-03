import 'package:flutter_test/flutter_test.dart';
import 'package:squarecircle_example/main.dart';

void main() {
  testWidgets('SquareCircle Playground renders without overflow', (
    tester,
  ) async {
    await tester.pumpWidget(const SquareCircleShowcaseApp());
    await tester.pumpAndSettle();

    expect(find.text('Square Circle Playground'), findsOneWidget);
    expect(find.text('Healthy 30 Minute Recipes'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
