import 'package:flutter_test/flutter_test.dart';

import 'package:pet_care/main.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PetCareApp());
    expect(find.byType(PetCareApp), findsOneWidget);
  });
}
