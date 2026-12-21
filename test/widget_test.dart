import 'package:flutter_test/flutter_test.dart';

import 'package:classwork_3/main.dart';

void main() {
  testWidgets('Dashboard shows all pages', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Dashboard'), findsOneWidget);
    expect(find.text('Arithmetic'), findsOneWidget);
    expect(find.text('Area of Circle'), findsOneWidget);
    expect(find.text('Simple Interest'), findsOneWidget);
    expect(find.text('Student Details'), findsOneWidget);
  });
}
