import 'package:flutter/material.dart';
import 'package:morphix_ds_playground/morphix_ds_playground.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({required this.onConfirm, super.key});

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmar pedido')),
      body: Padding(
        padding: const EdgeInsets.all(DsSpacing.md),
        child: DsCard(
          title: 'Resumo do pedido',
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Total de R\$ 129,90'),
              const SizedBox(height: DsSpacing.md),
              DsButton(label: 'Finalizar compra', onPressed: onConfirm),
            ],
          ),
        ),
      ),
    );
  }
}
