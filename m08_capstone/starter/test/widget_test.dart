import 'package:flutter_test/flutter_test.dart';
import 'package:starter/main.dart';

void main() {
  testWidgets('starter renders the placeholder home', (tester) async {
    await tester.pumpWidget(const CapstoneApp());
    expect(find.text('Capstone starter'), findsOneWidget);
  });
}
