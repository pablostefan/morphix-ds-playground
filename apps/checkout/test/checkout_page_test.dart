import 'package:checkout/checkout_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('confirma o pedido pelo botão do design system', (tester) async {
    var confirmed = false;
    await tester.pumpWidget(
      MaterialApp(home: CheckoutPage(onConfirm: () => confirmed = true)),
    );
    expect(find.text('Resumo do pedido'), findsOneWidget);
    await tester.tap(find.text('Finalizar compra'));
    expect(confirmed, isTrue);
  });
}
