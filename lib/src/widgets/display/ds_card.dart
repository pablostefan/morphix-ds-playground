import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../../tokens/ds_spacing.dart';

/// Cartao com titulo e conteudo livre.
@Morphix(category: 'Display')
class DsCard extends StatelessWidget {
  const DsCard({
    required this.title,
    required this.child,
    this.accent,
    this.padding = const EdgeInsets.all(20),
    super.key,
  });

  final String title;
  final Widget child;
  final Color? accent;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: padding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(color: accent ?? scheme.primary),
            ),
            const SizedBox(height: DsSpacing.sm),
            child,
          ],
        ),
      ),
    );
  }
}
