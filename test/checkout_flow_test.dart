import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morphix_ds_playground/morphix_ds_playground.dart';
import 'package:morphix_ds_playground/src/morphix/stories.dart';

void main() {
  testWidgets('checkout preserves edits, recalculates delivery and resets', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(360, 380));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MaterialApp(home: CheckoutFlow()));
    Future<void> tap(String text) async {
      await tester.ensureVisible(find.text(text));
      await tester.tap(find.text(text));
      await tester.pumpAndSettle();
    }

    await tester.tap(find.byTooltip('Adicionar unidade'));
    await tester.pumpAndSettle();
    expect(find.text('Total: R\$ 178'), findsOneWidget);
    await tap('Escolher entrega');
    await tap('Entrega expressa');
    await tap('Revisar pedido');
    expect(find.text('Total: R\$ 193'), findsOneWidget);
    await tap('Voltar');
    expect(
      tester.widget<SwitchListTile>(find.byType(SwitchListTile)).value,
      isTrue,
    );
    await tap('Entrega expressa');
    await tap('Revisar pedido');
    expect(find.text('Total: R\$ 178'), findsOneWidget);
    await tap('Confirmar pedido');
    expect(find.text('Pedido confirmado'), findsOneWidget);
    await tap('Nova compra');
    expect(find.text('Total: R\$ 89'), findsOneWidget);
  });

  testWidgets('checkout stories open each stage with a clean state', (
    tester,
  ) async {
    Future<void> show(WidgetBuilder story) async {
      await tester.pumpWidget(MaterialApp(home: Builder(builder: story)));
      await tester.pumpAndSettle();
    }

    await show(checkoutFlowNavigate);
    await tester.tap(find.byTooltip('Adicionar unidade'));
    await tester.pumpAndSettle();
    expect(find.text('Total: R\$ 178'), findsOneWidget);

    await show(checkoutFlowCart);
    expect(find.text('Carrinho'), findsOneWidget);
    expect(find.text('Total: R\$ 89'), findsOneWidget);

    await show(checkoutFlowDelivery);
    expect(find.text('Entrega'), findsOneWidget);
    expect(find.byType(SwitchListTile), findsOneWidget);

    await show(checkoutFlowReview);
    expect(find.text('Revisão do pedido'), findsOneWidget);
    expect(find.text('Total: R\$ 89'), findsOneWidget);

    await show(checkoutFlowConfirmation);
    expect(find.text('Pedido confirmado'), findsOneWidget);
    expect(
      find.text('Simulação concluída. Nenhuma cobrança foi feita.'),
      findsOneWidget,
    );
  });
}
