import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morphix_ds_playground/src/widgets/feedback/ds_notice.dart';

void main() {
  testWidgets('combina variante, ícone e duração sem duplicar semântica', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpWidget(
      const MaterialApp(
        home: DsNotice(
          message: 'Pedido pronto',
          variant: DsNoticeVariant.highlighted,
          duration: Duration(milliseconds: 350),
        ),
      ),
    );
    expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
    expect(find.bySemanticsLabel('Pedido pronto'), findsOneWidget);
    expect(
      tester.widget<AnimatedContainer>(find.byType(AnimatedContainer)).duration,
      const Duration(milliseconds: 350),
    );
    await tester.pumpWidget(
      const MaterialApp(
        home: DsNotice(
          message: 'Pedido pronto',
          inverted: true,
          showIcon: false,
          duration: Duration.zero,
        ),
      ),
    );
    expect(find.byType(DsNoticeIcon), findsNothing);
    semantics.dispose();
  });

  testWidgets('parâmetro legado continua controlando o ícone', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        // ignore: deprecated_member_use_from_same_package
        home: DsNotice(message: 'Pronto', showLeadingIcon: false),
      ),
    );
    expect(find.byType(DsNoticeIcon), findsNothing);
  });
}
