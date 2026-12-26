import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../../tokens/ds_spacing.dart';

enum DsRatingSize {
  small(16),
  medium(24);

  const DsRatingSize(this.dimension);
  final double dimension;
}

/// Nota em estrelas com um rótulo ao lado.
@Morphix(
  args: {'label': 'Ótimo', 'value': 4},
  category: 'Inputs',
  figmaName: 'Avaliação',
  tags: ['novo'],
)
class DsRating extends StatelessWidget {
  const DsRating({
    required this.label,
    required this.value,
    this.size = DsRatingSize.medium,
    this.showLabel = true,
    super.key,
  });

  final String label;

  /// Estrelas preenchidas, de 0 a 5.
  final int value;
  final DsRatingSize size;
  final bool showLabel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      container: true,
      label: '$label, $value de 5',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var star = 1; star <= 5; star++)
            Icon(
              star <= value ? Icons.star : Icons.star_border,
              size: size.dimension,
              color: scheme.primary,
            ),
          if (showLabel) ...[
            const SizedBox(width: DsSpacing.sm),
            // DEMO: sem Flexible, para o fuzz achar o overflow com texto longo.
            Text(label),
          ],
        ],
      ),
    );
  }
}
