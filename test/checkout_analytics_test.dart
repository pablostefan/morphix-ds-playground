import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morphix/analytics_testing.dart';
import 'package:morphix_ds_playground/src/pages/checkout_flow.dart';

void main() {
  for (final expressDelivery in [false, true]) {
    testWidgets('checkout analytics match expressDelivery=$expressDelivery', (
      tester,
    ) async {
      final total = expressDelivery ? 104 : 89;
      final collector = AnalyticsCollector([
        ExpectedEvent('cart', 'view', properties: {'quantity': 1}),
        ExpectedEvent(
          'delivery',
          'view',
          properties: {'expressAvailable': expressDelivery},
        ),
        ExpectedEvent(
          'delivery',
          'select',
          properties: {
            'express': expressDelivery,
            'fee': expressDelivery ? 15 : 0,
          },
        ),
        ExpectedEvent('review', 'view', properties: {'total': total}),
        ExpectedEvent(
          'review',
          'submit',
          properties: {
            'quantity': 1,
            'express': expressDelivery,
            'total': total,
          },
        ),
        ExpectedEvent('receipt', 'view', properties: {'total': total}),
      ]);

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
