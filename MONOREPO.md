# Validação por equipe

A branch `codex/monorepo` serve de base para PRs de teste. O workflow anexa as prévias como artefatos por 14 dias e preserva o site da branch principal.

| Mudança | Jobs esperados |
| --- | --- |
| Cartão do DS e uso no checkout | ds |
| Perfil | profile |
| Token de espaçamento | ds e profile |

O checkout importa o DS via caminho local e não tem catálogo próprio. Seus usos depreciados são intencionais. O grafo do DS deve analisar os três pacotes. A alteração do checkout adiciona um uso de `DsSpacing.medium` sem mover a marcação para a chamada anterior.

Com acesso à dependência privada, execute `flutter pub get` na raiz e em cada app. Em uma branch de teste, confira a matriz na raiz com `dart run morphix ci scopes --from origin/codex/monorepo --to HEAD`. Para inspecionar a prévia, baixe o artefato `morphix-site-<equipe>` no Actions, extraia e sirva a pasta com `python3 -m http.server 8080`.
