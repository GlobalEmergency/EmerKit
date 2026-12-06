import 'package:emerkit/app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Opens Glasgow as a Material page and returns to the tool list',
      (WidgetTester tester) async {
    await tester.pumpWidget(const EmerKitApp());
    await tester.pumpAndSettle();
    expect(find.text('EmerKit'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    final glasgow = find.text('Glasgow');
    await tester.ensureVisible(glasgow);
    await tester.tap(glasgow);
    await tester.pumpAndSettle();

    final heading = find.text('Escala de Glasgow');
    expect(heading, findsOneWidget);
    final route = ModalRoute.of(tester.element(heading));
    expect(route?.settings, isA<MaterialPage<void>>());

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(glasgow, findsOneWidget);
  });
}
