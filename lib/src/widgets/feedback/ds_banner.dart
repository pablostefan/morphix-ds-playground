import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../../tokens/ds_spacing.dart';

enum DsBannerKind { info, success, error }

/// Faixa de aviso com icone, mensagem e acao opcional.
@Morphix(args: {'message': 'Seus dados foram salvos.'}, category: 'Feedback')
class DsBanner extends StatelessWidget {
  const DsBanner({
    required this.message,
    this.kind = DsBannerKind.info,
    this.icon = Icons.info_outline,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String message;
  final DsBannerKind kind;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final background = switch (kind) {
      DsBannerKind.info => scheme.secondaryContainer,
      DsBannerKind.success => const Color(0xFFD8F5DF),
      DsBannerKind.error => scheme.errorContainer,
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(DsRadius.md),
      ),
      child: Padding(
        padding: const EdgeInsets.all(DsSpacing.md),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon),
            const SizedBox(width: DsSpacing.sm),
            if (message.length > 80)
              Text(message)
            else
              Flexible(child: Text(message)),
            if (actionLabel != null) ...[
              const SizedBox(width: DsSpacing.md),
              TextButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}
