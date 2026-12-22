import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../tokens/ds_spacing.dart';
import '../widgets/actions/ds_button.dart';
import '../widgets/display/ds_badge.dart';
import '../widgets/display/ds_card.dart';
import '../widgets/feedback/ds_banner.dart';
import '../widgets/inputs/ds_rating.dart';

class CheckoutItem {
  const CheckoutItem({required this.name, required this.cents});

  final String name;
  final int cents;
}

abstract class CheckoutApi {
  Future<List<CheckoutItem>> items();
}

enum CheckoutDelivery { standard, express }

/// Mostra o ambiente que envolve só as prévias que pedem `checkout`.
@MorphixHarness(name: 'checkout')
Widget checkoutHarness(BuildContext context, Widget child) => Column(
  children: [
    const SafeArea(bottom: false, child: DsBadge(label: 'Ambiente de teste')),
    Expanded(child: child),
  ],
);

/// Resumo do pedido, com API simulada pelo Morphix.
@MorphixPage(
  category: 'Pages',
  viewport: 'tablet',
  harness: 'checkout',
  provides: ['CheckoutApi'],
  args: {'coupon': 'FRETE10', 'delivery': CheckoutDelivery.express},
)
class CheckoutPage extends StatefulWidget {
  const CheckoutPage({
    required this.api,
    this.coupon,
    this.delivery = CheckoutDelivery.standard,
    super.key,
  });

  final CheckoutApi api;
  final String? coupon;
  final CheckoutDelivery delivery;

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  late final Future<List<CheckoutItem>> _items = widget.api.items();

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Resumo do pedido')),
    body: FutureBuilder<List<CheckoutItem>>(
      future: _items,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(
            child: DsBanner(
              message: 'Não foi possível carregar o pedido.',
              kind: DsBannerKind.error,
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: Text('Carregando o pedido…'));
        }
        final items = snapshot.requireData;
        if (items.isEmpty) {
          return const Center(child: Text('Seu pedido está vazio.'));
        }
        return ListView(
          padding: const EdgeInsets.all(DsSpacing.lg),
          children: [
            for (final item in items)
              DsCard(
                title: item.name,
                child: Text('R\$ ${(item.cents / 100).toStringAsFixed(2)}'),
              ),
            const SizedBox(height: DsSpacing.md),
            Text(
              widget.delivery == CheckoutDelivery.express
                  ? 'Entrega expressa'
                  : 'Entrega padrão',
              // DEMO: cor literal, para a governança.
              style: const TextStyle(color: Color(0xFF00695C)),
            ),
            if (widget.coupon != null) Text('Cupom ${widget.coupon}'),
            const DsRating(label: 'Loja bem avaliada', value: 4),
            const SizedBox(height: DsSpacing.md),
            DsButton(label: 'Pagar', onPressed: () {}),
            // DEMO: botão do Material com equivalente no DS, para a governança.
            ElevatedButton(onPressed: () {}, child: const Text('Voltar')),
          ],
        );
      },
    ),
  );
}
