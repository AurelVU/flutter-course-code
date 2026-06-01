import 'package:flutter_test/flutter_test.dart';
import 'package:nav_forms_demo/main.dart';

void main() {
  testWidgets('home shows three tiles', (tester) async {
    await tester.pumpWidget(const NavFormsApp());
    await tester.pumpAndSettle();

    expect(find.text('M3 — Navigation & Forms'), findsOneWidget);
    expect(find.text('List → details (go_router params)'), findsOneWidget);
    expect(find.text('Form with validation'), findsOneWidget);
    expect(find.text('Dialog, SnackBar, BottomSheet'), findsOneWidget);
  });
}
