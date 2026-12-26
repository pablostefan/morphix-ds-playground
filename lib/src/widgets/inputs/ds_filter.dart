import 'package:material_ui/material_ui.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

/// Filtro de lista, já no Material separado (`package:material_ui`).
///
/// Os demais componentes seguem em `package:flutter/material.dart`.
@Morphix(
  args: {
    'label': 'Frete grátis',
    'side': BorderSide(color: Colors.teal, width: 2),
  },
  category: 'Inputs',
  tags: ['novo', 'material_ui'],
)
class DsFilter extends StatelessWidget {
  const DsFilter({
    required this.label,
    required this.side,
    this.selected = false,
    this.enabled = true,
    super.key,
  });

  final String label;
  final BorderSide side;
  final bool selected;
  final bool enabled;

  @override
  Widget build(BuildContext context) => FilterChip(
    label: Text(label),
    side: side,
    selected: selected,
    onSelected: enabled ? (_) {} : null,
  );
}
