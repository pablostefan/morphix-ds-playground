import 'package:flutter/material.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({required this.onConfirm, super.key});

  final VoidCallback onConfirm;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confirmar pedido')),
      body: Card(
        color: const Color(0xFFF7F3EF),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Resumo do pedido',
                style: TextStyle(fontSize: 18, color: Color(0xFF573A2C)),
              ),
              const SizedBox(height: 20),
              const Text('Total de R\$ 129,90'),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onConfirm,
                child: const Text('Finalizar compra'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
