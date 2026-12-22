# Morphix DS Playground

Design system externo para experimentar o [Morphix](https://github.com/pablostefan/morphix) com componentes, páginas e fluxos reais.

- Componentes de botão, badge, avatar, cartão, banner, aviso e campo de texto.
- Temas Aurora, Ember e Tide, claros e escuros, com densidade ajustável no exemplo de aviso.
- Páginas de histórico e rastreamento fictício e fluxo interativo de cadastro.
- Exemplos de `@Morphix`, `@Story`, `@MorphixTheme` e da anotação nativa Flutter `@Preview` em `lib/src/morphix/native_previews.dart`.

A [prévia publicada](https://pablostefan.github.io/morphix-ds-playground/) é atualizada pelo pipeline do Morphix. Pull requests também geram prévias e comparação visual.

## Executar localmente

O playground usa Flutter 3.50.2 no CI. A anotação nativa `@Preview` exige Flutter 3.35 ou superior; isso não altera o requisito mínimo do Morphix para projetos que não a usam.

```bash
flutter pub get
flutter analyze --no-fatal-infos
flutter test
dart run morphix doctor
dart run morphix serve
```

O catálogo é gerado em `.dart_tool`, fora do Git. No catálogo, abra as categorias de páginas e fluxos para experimentar os exemplos.

O [plano de evolução](docs/PLAYGROUND_EVOLUTION.md) registra os próximos cenários e limitações verificadas.

## Integração

Os pacotes do Morphix usam `ref: main`. Com um SHA, `flutter pub get` só resolve com override e o catálogo gerado não resolve, porque o override não chega ao pacote de `.dart_tool`. Para avançar, rode `flutter pub upgrade morphix morphix_annotations morphix_capture`.

Para gerar as telas do fluxo de compra, rode `dart run morphix capture --flow compra --profile phone`. O job `capture` anexa o mesmo resultado a cada PR.

O app `examples/loja_demo` consome o design system e alimenta os usos depreciados do grafo.

O Morphix interpreta um subconjunto dos parâmetros do `@Preview`: por exemplo, `theme`, `textScaleFactor` e `localizations` ainda não são aplicados. Consulte a documentação do Morphix para as limitações completas.

Na versão fixada, valores padrão de propriedades que referenciam constantes próprias podem gerar código sem o import necessário. Por isso, o valor padrão de `DsCard.padding` está explícito no construtor; o token equivalente é `DsSpacing.md`.

## Testes de regressão

Cada defeito confirmado em `_morphix/impact/support.json` pode ter um teste isolado em `test/regressions/issue_<ID>_test.dart` (por exemplo `issue_DEMO-102_test.dart`). Após o merge da PR de correção, o workflow `morphix-regressions.yml` roda o verificador de `tools/regression/` no commit anterior ao merge (deve falhar numa expectativa) e no commit integrado (deve passar). Só então publica a evidência em `_morphix/impact/regressions.json`, na branch `gh-pages`. Erro de compilação ou de infraestrutura nunca vira evidência. A PR #1 é o ambiente permanente de testes do Morphix e não deve ser fechada nem integrada.
