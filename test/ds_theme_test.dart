import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morphix_ds_playground/morphix_ds_playground.dart';

void main() {
  test('brand override and density remain isolated', () {
    final aurora = DsTokens.resolve(DsBrand.aurora);
    final ember = DsTokens.resolve(DsBrand.ember);
    final tide = DsTokens.resolve(DsBrand.tide);
    final compact = DsTokens.resolve(
      DsBrand.aurora,
      density: DsDensity.compact,
    );
    expect(ember.component.radius, DsRadius.sm);
    expect(aurora.component.radius, DsRadius.md);
    expect(tide.component.radius, DsRadius.md);
    expect(ember.primitives.radius, aurora.primitives.radius);
    expect(compact.component.padding, lessThan(aurora.component.padding));
    expect(compact.colors.primary, aurora.colors.primary);
  });

  test(
    'light and dark semantic surfaces and inverted content have contrast',
    () {
      for (final brand in DsBrand.values) {
        for (final brightness in Brightness.values) {
          final colors = DsTokens.resolve(brand, brightness: brightness).colors;
          double contrast(Color a, Color b) {
            final l1 = a.computeLuminance();
            final l2 = b.computeLuminance();
            return (l1 > l2 ? l1 + .05 : l2 + .05) /
                (l1 > l2 ? l2 + .05 : l1 + .05);
          }

          expect(
            contrast(colors.onSurface, colors.surface),
            greaterThanOrEqualTo(4.5),
          );
          expect(
            contrast(colors.onInverseSurface, colors.inverseSurface),
            greaterThanOrEqualTo(4.5),
          );
          expect(
            contrast(colors.onPrimary, colors.primary),
            greaterThanOrEqualTo(4.5),
          );
        }
      }
    },
  );

  testWidgets('scope propagates changes and Material theme provides fallback', (
    tester,
  ) async {
    Widget app(DsTokens tokens) => MaterialApp(
      theme: buildDsTheme(DsBrand.tide),
      home: DsTheme(
        tokens: tokens,
        child: Builder(
          builder: (context) => Text(DsTheme.of(context).brand.label),
        ),
      ),
    );
    await tester.pumpWidget(app(DsTokens.resolve(DsBrand.aurora)));
    expect(find.text('Aurora'), findsOneWidget);
    await tester.pumpWidget(app(DsTokens.resolve(DsBrand.ember)));
    expect(find.text('Ember'), findsOneWidget);
    await tester.pumpWidget(
      MaterialApp(
        theme: buildDsTheme(DsBrand.tide, brightness: Brightness.dark),
        home: Builder(
          builder: (context) => Text(
            '${DsTheme.of(context).brand.label} ${DsTheme.of(context).brightness.name}',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Tide dark'), findsOneWidget);
  });
}
