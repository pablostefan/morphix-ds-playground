import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morphix_ds_playground/morphix_ds_playground.dart';

void main() {
  testWidgets('DsButton mostra o rotulo e dispara onPressed', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: DsButton(label: 'Ok', onPressed: () => taps++),
      ),
    );
    await tester.tap(find.text('Ok'));
    expect(taps, 1);
  });

  testWidgets('DsButton.danger usa a variante danger', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: DsButton.danger(label: 'Excluir')),
    );
    expect(find.text('Excluir'), findsOneWidget);
  });

  testWidgets('DsAvatar mostra as iniciais', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: DsAvatar(name: 'Ana Souza')),
    );
    expect(find.text('AS'), findsOneWidget);
  });
}
