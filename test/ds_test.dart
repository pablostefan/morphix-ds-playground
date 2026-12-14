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

  testWidgets('OrderHistoryPage composes order cards and statuses', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: OrderHistoryPage()));

    expect(find.text('My orders'), findsOneWidget);
    expect(find.text('Order #MX-1048'), findsOneWidget);
    expect(find.text('On its way'), findsOneWidget);
    expect(find.text('Track order'), findsOneWidget);
  });

  testWidgets('SignupFlow validates details and completes registration', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SignupFlow()));

    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your name'), findsOneWidget);
    expect(find.text('Enter a valid email'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'Ana Souza');
    await tester.enterText(find.byType(TextField).at(1), 'ana@example.com');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    expect(find.text('Review your details'), findsOneWidget);
    expect(find.text('Step 2 of 2 · Review details'), findsOneWidget);
    expect(find.text('Ready to create'), findsOneWidget);
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();
    expect(find.text('Your account is ready. Welcome!'), findsOneWidget);

    await tester.tap(find.text('Start again'));
    await tester.pumpAndSettle();
    expect(find.text('Step 1 of 2 · Your details'), findsOneWidget);
  });
}
