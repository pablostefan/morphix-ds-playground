import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';

import '../widgets/actions/ds_button.dart';
import '../widgets/display/ds_card.dart';
import '../widgets/feedback/ds_banner.dart';

// Previews nativos do Flutter: o Morphix tambem os le.

@Preview(name: 'Botao com icone', group: 'Native previews')
Widget iconButtonPreview() =>
    DsButton.icon(label: 'Salvar', icon: Icons.save, onPressed: () {});

@Preview(name: 'Acao destrutiva', group: 'Native previews')
Widget dangerButtonPreview() =>
    DsButton.danger(label: 'Excluir conta', onPressed: () {});

@Preview(name: 'Claro', group: 'Native previews')
@Preview(name: 'Escuro', group: 'Native previews', brightness: Brightness.dark)
Widget bannerPreview() => const DsBanner(
  message: 'Nao foi possivel salvar.',
  kind: DsBannerKind.error,
  actionLabel: 'Tentar de novo',
);

@Preview(name: 'Cartao', group: 'Native previews', size: Size(320, 140))
Widget cardPreview() =>
    const DsCard(title: 'Plano Plus', child: Text('R\$ 29 por mes'));
