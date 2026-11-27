import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:majesticons/majesticons.dart';

void main() {
  test('icons preserve glyphs and package font metadata', () {
    expect(Majesticons.camera_line.codePoint, 0xea0b);
    expect(Majesticons.heart_solid.codePoint, 0xebb6);
    for (final icon in [Majesticons.camera_line, Majesticons.heart_solid]) {
      expect(icon.fontFamily, 'majesticons');
      expect(icon.fontPackage, 'majesticons');
    }
  });

  testWidgets('bundled icons can be loaded and rendered', (tester) async {
    final font =
        await rootBundle.load('packages/majesticons/fonts/majesticons.ttf');
    expect(font.lengthInBytes, greaterThan(0));
    await tester
        .pumpWidget(const MaterialApp(home: Icon(Majesticons.heart_solid)));
    expect(find.byIcon(Majesticons.heart_solid), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
