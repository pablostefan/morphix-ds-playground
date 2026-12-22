import 'package:flutter/material.dart';
import 'package:morphix_ds_playground/morphix_ds_playground.dart';

/// Tela de um app que usa o design system.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Column(
      children: [
        const DsNotice(
          message: 'Frete grátis hoje.',
          // DEMO: parâmetro depreciado, para o grafo de consumidores.
          // ignore: deprecated_member_use
          showLeadingIcon: false,
        ),
        DsButton(label: 'Comprar', onPressed: () {}),
      ],
    ),
  );
}
