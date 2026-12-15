import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../widgets/actions/ds_button.dart';

/// Simulated checkout. No payment or order is sent.
@MorphixPage(category: 'Flows', tags: ['morphix:flow'], auto: false)
class CheckoutFlow extends StatefulWidget {
  const CheckoutFlow({super.key, this.expressDelivery = true, this.onEvent})
    : _initialStep = _Step.cart;

  const CheckoutFlow.cart({
    super.key,
    this.expressDelivery = true,
    this.onEvent,
  }) : _initialStep = _Step.cart;

  const CheckoutFlow.delivery({
    super.key,
    this.expressDelivery = true,
    this.onEvent,
  }) : _initialStep = _Step.delivery;

  const CheckoutFlow.review({
    super.key,
    this.expressDelivery = true,
    this.onEvent,
  }) : _initialStep = _Step.review;

  const CheckoutFlow.confirmation({
    super.key,
    this.expressDelivery = true,
    this.onEvent,
  }) : _initialStep = _Step.receipt;

  final bool expressDelivery;
  final void Function(
    String step,
    String event, {
    Map<String, Object?> properties,
  })?
  onEvent;
  final _Step _initialStep;

  @override
  State<CheckoutFlow> createState() => _CheckoutFlowState();
}

enum _Step { cart, delivery, review, receipt }

class _CheckoutFlowState extends State<CheckoutFlow> {
  late _Step step;
  int quantity = 1;
  bool express = false;

  @override
  void initState() {
    super.initState();
    step = widget._initialStep;
    _recordView();
  }

  int get fee => express ? 15 : 0;
  int get total => 89 * quantity + fee;

  @override
  void didUpdateWidget(CheckoutFlow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (step != _Step.receipt && !widget.expressDelivery) express = false;
  }

  void _recordView() {
    widget.onEvent?.call(
      step.name,
      'view',
      properties: switch (step) {
        _Step.cart => {'quantity': quantity},
        _Step.delivery => {'expressAvailable': widget.expressDelivery},
        _Step.review || _Step.receipt => {'total': total},
      },
    );
  }

  void _navigate(_Step next) {
    setState(() {
      if (step == _Step.receipt) {
        quantity = 1;
        express = false;
      }
      step = next;
    });
    _recordView();
  }

  void _advance() {
    if (step == _Step.delivery) {
      widget.onEvent?.call(
        'delivery',
        'select',
        properties: {'express': express, 'fee': fee},
      );
    } else if (step == _Step.review) {
      widget.onEvent?.call(
        'review',
        'submit',
        properties: {'quantity': quantity, 'express': express, 'total': total},
      );
    }
    _navigate(
      step == _Step.receipt ? _Step.cart : _Step.values[step.index + 1],
    );
  }

  @override
  Widget build(BuildContext context) {
    final delivery = express
        ? 'Expressa · 1 dia útil · R\$ 15'
        : 'Padrão · 5 dias úteis · grátis';
    final (title, action) = switch (step) {
      _Step.cart => ('Carrinho', 'Escolher entrega'),
      _Step.delivery => ('Entrega', 'Revisar pedido'),
      _Step.review => ('Revisão do pedido', 'Confirmar pedido'),
      _Step.receipt => ('Pedido confirmado', 'Nova compra'),
    };
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 460),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Compra simulada · ${step.index + 1} de 4'),
                const SizedBox(height: 8),
                LinearProgressIndicator(value: (step.index + 1) / 4),
                const SizedBox(height: 12),
                Text(title, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                if (step == _Step.cart)
                  Row(
                    children: [
                      const Expanded(
                        child: Text('Mochila urbana\nR\$ 89 por unidade'),
                      ),
                      IconButton(
                        tooltip: 'Remover unidade',
                        onPressed: quantity > 1
                            ? () => setState(() => quantity--)
                            : null,
                        icon: const Icon(Icons.remove),
                      ),
                      Text('$quantity'),
                      IconButton(
                        tooltip: 'Adicionar unidade',
                        onPressed: quantity < 9
                            ? () => setState(() => quantity++)
                            : null,
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  )
                else if (step == _Step.delivery && !widget.expressDelivery)
                  Text(delivery)
                else if (step == _Step.delivery)
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Entrega expressa'),
                    subtitle: Text(delivery),
                    value: express,
                    onChanged: (value) => setState(() => express = value),
                  )
                else ...[
                  Text('$quantity × Mochila urbana'),
                  Text(delivery),
                  if (step == _Step.receipt)
                    const Padding(
                      padding: EdgeInsets.only(top: 12),
                      child: Text('Simulação concluída. Nenhuma cobrança foi feita.'),
                    ),
                ],
                const SizedBox(height: 12),
                Text(
                  'Total: R\$ $total',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 16),
                DsButton(label: action, onPressed: _advance),
                if (step == _Step.delivery || step == _Step.review)
                  TextButton(
                    onPressed: () => _navigate(_Step.values[step.index - 1]),
                    child: const Text('Voltar'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
