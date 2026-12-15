import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../../tokens/ds_spacing.dart';

enum DsBadgeTone { neutral, success, warning, error }

/// Selo pequeno de status.
@Morphix(args: {'label': 'Novo'}, category: 'Display')
class DsBadge extends StatelessWidget {
  const DsBadge({
    required this.label,
    this.tone = DsBadgeTone.neutral,
    this.dense = false,
    super.key,
  });

  final String label;
  final DsBadgeTone tone;
  final bool dense;

  Color _background(ColorScheme s) => switch (tone) {
    DsBadgeTone.neutral => s.surfaceContainerHighest,
    DsBadgeTone.success => const Color(0xFFD8F5DF),
    DsBadgeTone.warning => const Color(0xFFFFF0C2),
    DsBadgeTone.error => s.errorContainer,
  };

  /// Estado falado por leitores de tela; o selo neutro não anuncia nada.
  String? get _stateLabel => switch (tone) {
    DsBadgeTone.neutral => null,
    DsBadgeTone.success => 'Sucesso',
    DsBadgeTone.warning => 'Atenção',
    DsBadgeTone.error => 'Erro',
  };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final state = _stateLabel;
    return Semantics(
      container: true,
      label: state == null ? label : '$state: $label',
      excludeSemantics: true,
      child: _buildBadge(context, scheme),
    );
  }

  Widget _buildBadge(BuildContext context, ColorScheme scheme) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: _background(scheme),
        borderRadius: BorderRadius.circular(DsRadius.md),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: dense ? DsSpacing.sm + 2 : DsSpacing.md + 2,
          vertical: dense ? DsSpacing.xs / 2 : DsSpacing.xs,
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: switch (tone) {
              DsBadgeTone.neutral => scheme.onSurfaceVariant,
              DsBadgeTone.error => scheme.onErrorContainer,
              DsBadgeTone.success ||
              DsBadgeTone.warning => const Color(0xFF1B1B1F),
            },
          ),
        ),
      ),
    );
  }
}
