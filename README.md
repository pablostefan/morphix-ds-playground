# morphix-ds-playground

Design system de teste para validar o [Morphix](https://github.com/pablostefan/morphix).

- 6 componentes (`DsButton`, `DsBadge`, `DsAvatar`, `DsCard`, `DsBanner`, `DsTextField`) com `@Morphix`.
- Duas marcas (Aurora e Ember), claro e escuro, em `lib/src/tokens` e `lib/src/theme`.
- `lib/src/morphix/themes.dart`: `@MorphixTheme` para as marcas.
- `lib/src/morphix/stories.dart`: `@Story` para construtor nomeado e factory do `DsButton`.
- `lib/src/morphix/native_previews.dart`: previews nativos do Flutter (`@Preview`) lidos pelo Morphix.

```bash
flutter pub get
dart run morphix doctor
dart run morphix serve     # catalogo gerado em .dart_tool, fora do Git
```

Nada gerado vai para o Git: o repo guarda so as anotacoes, o `morphix.yaml` e o workflow.
