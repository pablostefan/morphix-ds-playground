# Morphix DS Playground

Design system externo para experimentar o [Morphix](https://github.com/pablostefan/morphix) com componentes, páginas e fluxos reais.

- Seis componentes: botão, badge, avatar, cartão, banner e campo de texto.
- Temas Aurora e Ember, claros e escuros.
- Página de histórico de pedidos e fluxo interativo de cadastro.
- Exemplos de `@Morphix`, `@Story`, `@MorphixTheme` e da anotação nativa Flutter `@Preview` em `lib/src/morphix/native_previews.dart`.

A [prévia publicada](https://pablostefan.github.io/morphix-ds-playground/) é atualizada pelo pipeline do Morphix. Pull requests também geram prévias e comparação visual.

## Executar localmente

O playground usa Flutter 3.50.2 no CI. A anotação nativa `@Preview` exige Flutter 3.35 ou superior; isso não altera o requisito mínimo do Morphix para projetos que não a usam.

```bash
flutter pub get
(cd apps/checkout && flutter pub get && flutter test)
flutter analyze --no-fatal-infos
flutter test
dart run morphix doctor
dart run morphix serve
```

O catálogo é gerado em `.dart_tool`, fora do Git. No catálogo, abra as categorias de páginas e fluxos para experimentar os exemplos.

## Equipe consumidora de exemplo

O pacote Flutter em [apps/checkout](apps/checkout) simula uma equipe que importa o design system por caminho local. A [tela de checkout](apps/checkout/lib/checkout_page.dart) usa a API pública do pacote, sem anotações ou dependência direta do Morphix. O teste toca em “Finalizar compra” e verifica a confirmação.

Com uma versão do Morphix que suporte `graph.consumers`, abra **Impacto → Grafo** e procure `CheckoutPage`. A tela usa `DsCard`, `DsButton` e `DsSpacing`. Em **Usos depreciados**, filtre por `apps/checkout`. Os usos de `DsButton.legacy` e `DsSpacing.medium` são intencionais. Para simular uma migração, troque-os por `DsButton` e `DsSpacing.md` e gere o grafo novamente.

## Analytics do checkout

Execute `flutter test test/checkout_analytics_test.dart` na raiz. Com
`expressDelivery` desligada, o checkout oferece apenas entrega padrão (R$ 89).
Com a opção disponível, o teste seleciona a expressa (R$ 104). Alterar a
configuração após a confirmação preserva o total do recibo.

O teste confere as quatro visualizações (`cart`, `delivery`, `review` e
`receipt`), a escolha de entrega (`delivery/select`) e a confirmação
(`review/submit`). O coletor funciona em memória, sem enviar dados.
Os seis eventos valem para uma compra sem voltar ou reiniciar. Revisitar
uma tela gera outra visualização legítima.

O job `checks` salva o relatório no artefato `morphix-analytics`, inclusive
quando uma asserção falha. Para reproduzir localmente, rode a suíte completa:

```bash
MORPHIX_ANALYTICS_REPORT=build/morphix/analytics.json flutter test
```

O JSON mostra eventos esperados e observados por cenário e os problemas
encontrados. Os valores das propriedades ficam fora do relatório.

O job `morphix` restaura o artefato da mesma execução para publicar o
relatório junto com a prévia. Abra **Impacto → Analytics** na branch em
revisão para conferir os dois cenários e localizar falhas por etapa.
Se faltar o relatório, a comparação visual continua disponível.

## Integração

O workflow executa a CLI do SDK e seleciona o Studio com `--studio-ref main`. Para atualizar o SDK e as anotações, ajuste as duas referências Git no `pubspec.yaml` para o mesmo commit publicado e resolva as dependências da raiz e do checkout.

O Morphix interpreta um subconjunto dos parâmetros do `@Preview`: por exemplo, `theme`, `textScaleFactor` e `localizations` ainda não são aplicados. Consulte a documentação do Morphix para as limitações completas.

Na versão fixada, valores padrão de propriedades que referenciam constantes próprias podem gerar código sem o import necessário. Por isso, o valor padrão de `DsCard.padding` está explícito no construtor; o token equivalente é `DsSpacing.md`.

## Testes de regressão

Cada defeito confirmado em `_morphix/impact/support.json` pode ter um teste isolado em `test/regressions/issue_<ID>_test.dart` (por exemplo `issue_DEMO-102_test.dart`). Após o merge da PR de correção, o workflow `morphix-regressions.yml` roda o verificador de `tools/regression/` no commit anterior ao merge (deve falhar numa expectativa) e no commit integrado (deve passar). Só então publica a evidência em `_morphix/impact/regressions.json`, na branch `gh-pages`. Erro de compilação ou de infraestrutura nunca vira evidência. A PR #1 é o ambiente permanente de testes do Morphix e não deve ser fechada nem integrada.
