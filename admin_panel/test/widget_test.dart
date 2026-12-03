import 'package:flutter_test/flutter_test.dart';
import 'package:squarecircle_admin/main.dart';

void main() {
  testWidgets('SquareCircleAdminApp renders without overflow', (tester) async {
    await tester.pumpWidget(const SquareCircleAdminApp());
    await tester.pumpAndSettle();

    expect(find.text('Dashboard'), findsWidgets);
    expect(find.text('Active Sessions'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
