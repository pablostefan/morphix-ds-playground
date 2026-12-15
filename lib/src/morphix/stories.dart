import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../widgets/actions/ds_button.dart';
import '../pages/checkout_flow.dart';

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
