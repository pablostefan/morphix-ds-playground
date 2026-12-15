// ignore_for_file: file_names
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morphix_ds_playground/morphix_ds_playground.dart';

void main() {
  testWidgets('DEMO-102: o selo de erro anuncia o estado de alerta', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: DsBadge(label: 'Pagamento recusado', tone: DsBadgeTone.error),
        ),
      ),
    );
    expect(
      tester.getSemantics(find.byType(DsBadge)).label,
      'Erro: Pagamento recusado',
    );
    semantics.dispose();
  });
}
