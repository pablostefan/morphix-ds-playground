import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../widgets/actions/ds_button.dart';

// Stories escritas a mao para o que o construtor nao gera.

@Story(DsButton, name: 'Icone')
Widget dsButtonIcon(BuildContext context) =>
    DsButton.icon(label: 'Salvar', icon: Icons.save, onPressed: () {});

@Story(DsButton, name: 'Danger (factory)')
Widget dsButtonDanger(BuildContext context) =>
    DsButton.danger(label: 'Excluir', onPressed: () {});
