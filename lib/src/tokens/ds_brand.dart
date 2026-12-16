import 'package:flutter/material.dart';

/// Uma marca do design system: so cores e tipografia, nada de widget.
enum DsBrand {
  aurora(label: 'Aurora', seed: Color(0xFF4F46E5), fontFamily: null),
  ember(label: 'Ember', seed: Color(0xFFE5543C), fontFamily: 'serif'),
  tide(label: 'Tide', seed: Color(0xFF087F8C), fontFamily: null);

  const DsBrand({
    required this.label,
    required this.seed,
    required this.fontFamily,
  });

  /// Nome mostrado no seletor de marcas.
  final String label;
  final Color seed;
  final String? fontFamily;
}
