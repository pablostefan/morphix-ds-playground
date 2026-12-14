import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morphix_ds_playground/morphix_ds_playground.dart';

void main() {
  testWidgets('DEMO-103: error badge text meets AA contrast in dark mode', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: buildDsTheme(DsBrand.aurora, brightness: Brightness.dark),
        home: const Scaffold(
          body: DsBadge(label: 'Erro', tone: DsBadgeTone.error),
        ),
      ),
    );

    final text = tester.widget<Text>(find.text('Erro'));
    final box = tester.widget<DecoratedBox>(
      find.descendant(
        of: find.byType(DsBadge),
        matching: find.byType(DecoratedBox),
      ),
    );
    final foreground = text.style!.color!.computeLuminance();
    final background = (box.decoration as BoxDecoration).color!
        .computeLuminance();
    final contrast =
        (math.max(foreground, background) + 0.05) /
        (math.min(foreground, background) + 0.05);
    expect(contrast, greaterThanOrEqualTo(4.5));
  });
}
