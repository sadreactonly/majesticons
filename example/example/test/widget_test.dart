import 'package:example/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('gallery filters icons by name', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Majesticons Demo'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'camera_line');
    await tester.pumpAndSettle();
    expect(find.widgetWithText(Card, 'camera_line'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'no_matching_icon');
    await tester.pumpAndSettle();
    expect(find.byType(Card), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
