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
    this.onDismiss,
    super.key,
  });

  final String message;
  final DsBannerKind kind;
  final IconData icon;
  final String? actionLabel;
  final VoidCallback? onAction;

  /// Mostra um botão para fechar a faixa.
  final VoidCallback? onDismiss;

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
        // DEMO: valor fora da escala de DsSpacing, para a checagem de tokens.
        padding: const EdgeInsets.all(18),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon),
            const SizedBox(width: DsSpacing.sm),
            Flexible(child: Text(message)),
            if (actionLabel != null) ...[
              const SizedBox(width: DsSpacing.md),
              TextButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
            // DEMO: sem tooltip e menor que 44 pt, para o achado de acessibilidade.
            if (onDismiss != null)
              GestureDetector(
                onTap: onDismiss,
                child: const Icon(Icons.close, size: 20),
              ),
          ],
        ),
      ),
    );
  }
}
