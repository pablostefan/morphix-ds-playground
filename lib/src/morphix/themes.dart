import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../theme/ds_theme.dart';
import '../tokens/ds_brand.dart';

// Temas do catalogo do Morphix. Sem name: tema padrao (Aurora).
// Com name: marca extra no seletor de marcas.

@MorphixTheme()
ThemeData auroraLight() => buildDsTheme(DsBrand.aurora);

@MorphixTheme(dark: true)
ThemeData auroraDark() =>
    buildDsTheme(DsBrand.aurora, brightness: Brightness.dark);

@MorphixTheme(name: 'Ember')
ThemeData emberLight() => buildDsTheme(DsBrand.ember);

@MorphixTheme(name: 'Ember', dark: true)
ThemeData emberDark() =>
    buildDsTheme(DsBrand.ember, brightness: Brightness.dark);

@MorphixTheme(name: 'Tide')
ThemeData tideLight() => buildDsTheme(DsBrand.tide);

@MorphixTheme(name: 'Tide', dark: true)
ThemeData tideDark() => buildDsTheme(DsBrand.tide, brightness: Brightness.dark);
