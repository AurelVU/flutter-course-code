import 'package:flutter_test/flutter_test.dart';
import 'package:widgets_demo/main.dart';

void main() {
  testWidgets('Home shows all 7 demo entries', (tester) async {
    await tester.pumpWidget(const WidgetsDemoApp());

    expect(find.text('M2 — Widgets demo'), findsOneWidget);
    expect(find.text('StatelessWidget & widget tree'), findsOneWidget);
    expect(find.text('Material vs Cupertino'), findsOneWidget);
    expect(find.text('Layout (Row, Column, Expanded, Stack)'), findsOneWidget);
    expect(find.text('Lists (ListView.builder, GridView)'), findsOneWidget);
    expect(find.text('StatefulWidget & setState'), findsOneWidget);
    expect(find.text('Themes (Material 3, ColorScheme)'), findsOneWidget);
    expect(find.text('Peer-review challenge'), findsOneWidget);
  });
}
