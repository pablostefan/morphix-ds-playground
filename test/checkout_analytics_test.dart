import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morphix/analytics_testing.dart';
import 'package:morphix_ds_playground/src/pages/checkout_flow.dart';

AnalyticsCollector _checkoutContract(bool expressDelivery) {
  final total = expressDelivery ? 104 : 89;
  return AnalyticsCollector([
    ExpectedEvent('cart', 'view', properties: {'quantity': 1}),
    ExpectedEvent(
      'delivery',
      'view',
      properties: {'expressAvailable': expressDelivery},
    ),
    ExpectedEvent(
      'delivery',
      'select',
      properties: {'express': expressDelivery, 'fee': expressDelivery ? 15 : 0},
    ),
    ExpectedEvent('review', 'view', properties: {'total': total}),
    ExpectedEvent(
      'review',
      'submit',
      properties: {'quantity': 1, 'express': expressDelivery, 'total': total},
    ),
    ExpectedEvent('receipt', 'view', properties: {'total': total}),
  ]);
}

void main() {
  const configurations = {'checkout.standard': false, 'checkout.express': true};
  final scenarios = {
    for (final scenario in configurations.entries)
      scenario.key: _checkoutContract(scenario.value),
  };
  final output = Platform.environment['MORPHIX_ANALYTICS_REPORT'];
  if (output != null && output.isNotEmpty) {
    tearDownAll(() async {
      final file = File(output);
      await file.parent.create(recursive: true);
      await file.writeAsString(jsonEncode(buildAnalyticsReport(scenarios)));
    });
  }

  for (final scenario in configurations.entries) {
    final expressDelivery = scenario.value;
    testWidgets('checkout analytics match expressDelivery=$expressDelivery', (
      tester,
    ) async {
      final total = expressDelivery ? 104 : 89;
      final collector = scenarios[scenario.key]!;

      await tester.pumpWidget(
        MaterialApp(
          home: CheckoutFlow(
            expressDelivery: expressDelivery,
            onEvent: collector.record,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Carrinho'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
      expect(find.text('Total: R\$ 89'), findsOneWidget);

      await tester.tap(find.text('Escolher entrega'));
      await tester.pumpAndSettle();
      expect(find.text('Entrega'), findsOneWidget);
      expect(find.text('Padrão · 5 dias úteis · grátis'), findsOneWidget);

      if (expressDelivery) {
        expect(
          tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
          isFalse,
        );
        await tester.tap(find.byType(SwitchListTile));
        await tester.pumpAndSettle();
        expect(
          tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
          isTrue,
        );
        expect(find.text('Expressa · 1 dia útil · R\$ 15'), findsOneWidget);
        expect(find.text('Total: R\$ 104'), findsOneWidget);
      } else {
        expect(find.byType(SwitchListTile), findsNothing);
        expect(find.text('Total: R\$ 89'), findsOneWidget);
      }

      await tester.tap(find.text('Revisar pedido'));
      await tester.pumpAndSettle();
      expect(find.text('Revisão do pedido'), findsOneWidget);
      expect(find.text('Total: R\$ $total'), findsOneWidget);

      await tester.tap(find.text('Confirmar pedido'));
      await tester.pumpAndSettle();
      expect(find.text('Pedido confirmado'), findsOneWidget);
      expect(find.text('Total: R\$ $total'), findsOneWidget);
      await tester.pumpWidget(
        MaterialApp(
          home: CheckoutFlow(
            expressDelivery: !expressDelivery,
            onEvent: collector.record,
          ),
        ),
      );
      expect(find.text('Total: R\$ $total'), findsOneWidget);
      expect(collector.issues, isEmpty);
    });
  }
}
