import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../widgets/actions/ds_button.dart';
import '../pages/checkout_flow.dart';
import '../theme/ds_tokens.dart';
import '../widgets/feedback/ds_notice.dart';

// Stories escritas a mao para o que o construtor nao gera.

@Story(DsButton, name: 'Icone')
Widget dsButtonIcon(BuildContext context) =>
    DsButton.icon(label: 'Salvar', icon: Icons.save, onPressed: () {});

@Story(DsButton, name: 'Danger (factory)')
Widget dsButtonDanger(BuildContext context) =>
    DsButton.danger(label: 'Excluir', onPressed: () {});

@Story(CheckoutFlow, name: 'Navegar')
Widget checkoutFlowNavigate(BuildContext context) =>
    const CheckoutFlow(key: ValueKey('checkout-flow-navigate'));

@Story(CheckoutFlow, name: 'Carrinho')
Widget checkoutFlowCart(BuildContext context) =>
    const CheckoutFlow.cart(key: ValueKey('checkout-flow-cart'));

@Story(CheckoutFlow, name: 'Entrega')
Widget checkoutFlowDelivery(BuildContext context) =>
    const CheckoutFlow.delivery(key: ValueKey('checkout-flow-delivery'));

@Story(CheckoutFlow, name: 'Revisão')
Widget checkoutFlowReview(BuildContext context) =>
    const CheckoutFlow.review(key: ValueKey('checkout-flow-review'));

@Story(CheckoutFlow, name: 'Confirmação')
Widget checkoutFlowConfirmation(BuildContext context) =>
    const CheckoutFlow.confirmation(
      key: ValueKey('checkout-flow-confirmation'),
    );

/// Exercises combinations while retaining the catalog's brand and brightness.
@Story(DsNotice, name: 'Composicao e densidade')
Widget dsNoticeHarness(BuildContext context) => const _NoticeHarness();

class _NoticeHarness extends StatefulWidget {
  const _NoticeHarness();

  @override
  State<_NoticeHarness> createState() => _NoticeHarnessState();
}

class _NoticeHarnessState extends State<_NoticeHarness> {
  DsDensity density = DsDensity.comfortable;
  bool inverted = false;
  bool highlighted = true;

  @override
  Widget build(BuildContext context) {
    final active = DsTheme.of(context);
    final tokens = DsTokens.resolve(
      active.brand,
      brightness: active.brightness,
      density: density,
    );
    return DsTheme(
      tokens: tokens,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SwitchListTile(
            title: const Text('Densidade compacta'),
            value: density == DsDensity.compact,
            onChanged: (value) => setState(
              () => density = value ? DsDensity.compact : DsDensity.comfortable,
            ),
          ),
          SwitchListTile(
            title: const Text('Superfície invertida'),
            value: inverted,
            onChanged: (value) => setState(() => inverted = value),
          ),
          SwitchListTile(
            title: const Text('Destaque'),
            value: highlighted,
            onChanged: (value) => setState(() => highlighted = value),
          ),
          DsNotice(
            message: 'Tudo pronto para continuar.',
            variant: highlighted
                ? DsNoticeVariant.highlighted
                : DsNoticeVariant.neutral,
            inverted: inverted,
          ),
        ],
      ),
    );
  }
}
