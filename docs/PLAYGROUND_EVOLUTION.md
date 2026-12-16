# Evolução incremental do playground

O objetivo é exercitar caminhos reais de descoberta, geração e uso do Morphix com um catálogo pequeno. Cada etapa deve acrescentar um cenário composto e testes observáveis, evitando variantes que só multipliquem entradas. Exemplos e dados são fictícios.

## Etapas

1. **Fatia inicial:** tema reativo com três marcas, densidade, luminosidade e superfície invertida; tokens em camadas e override por marca; um componente com estilo e variantes separados; composição e página determinística com repositório falso, flag e navegação. Verificar propagação, isolamento, acessibilidade, claro/escuro e geração do catálogo real.
2. **Interação:** formulário com validação e estados; overlay com foco, teclado, fechamento e restauração de foco; movimento com duração configurável e respeito a movimento reduzido. Testar também estados desabilitados e erros.
3. **Conteúdo e composição:** asset local original com fallback; gráfico pequeno acessível com alternativa textual; componente com slots; receita e template que componham os componentes existentes. Documentar estados e parâmetros por componente, inclusive depreciações.
4. **Consumo e análise:** pacote consumidor externo mínimo para validar imports públicos e geração; comparar descoberta, dependências e grafo com os exemplos esperados. Conferir IDs e previews existentes antes e depois de cada alteração.
5. **Compatibilidade:** manter a verificação no SDK atual e acrescentar em paralelo uma verificação isolada com Flutter 3.24/Dart 3.5 para o subconjunto compatível, sem remover ou condicionar silenciosamente os `@Preview` atuais. Fixar versões e dependências compatíveis, executar análise, testes e geração nessa instalação; registrar explicitamente o que não pode ser coberto. Só ampliar a matriz após validar o recorte e seus resultados.

## Regressão do seletor de variantes

O enum `DsNoticeVariant` vive em `ds_notice_variant.dart`, um `part` da biblioteca `ds_notice.dart`. Após `dart run morphix generate`, o catálogo deve importar a biblioteca e oferecer o seletor automático de variante em **Ds Notice**. Alterne entre `neutral` e `highlighted` e confira a troca do ícone de informação pelo de confirmação com `showIcon` ativo. Faça a verificação nas propriedades do catálogo, separadamente dos controles internos da composição.

## Limitações verificadas na base

- O `pubspec.yaml` exige Dart `^3.11.0`, portanto o pacote atual não resolve diretamente em Dart 3.5. O workflow existente usa Flutter 3.50.2. A matriz antiga ainda precisa de um recorte isolado e dependências compatíveis verificadas.
- `lib/src/morphix/native_previews.dart` importa `flutter/widget_previews.dart`; o README registra que `@Preview` nativo exige Flutter 3.35 ou superior. A verificação em 3.24 precisa excluir esse arquivo do recorte antigo sem alterar os previews atuais; não se deve alegar cobertura de `@Preview` nessa versão.
- O README registra que a versão fixada do Morphix não aplica todos os parâmetros de `@Preview` e que constantes próprias como valores padrão podem gerar código sem import necessário. São limitações documentadas da integração, não hipóteses de correção neste plano.
- A página de rastreamento usa dados locais fixos, uma flag de apresentação e navegação local; ela não representa rede, persistência ou fluxo de produção.
- A interpolação de `DsTokens` troca valores na metade da transição, sem interpolar cores. Acessibilidade automatizada não substitui teste com leitor de tela real.

Antes de qualquer publicação, realizar QA independente e registrar o resultado.

## Piloto de prévias e notificações

Em Páginas → Delivery Points Page, alterne entre sucesso, vazio, erro e
carregamento. O gerador cria a implementação de teste de `DeliveryPointsApi`
e chama `providePoints` para instalar a dependência em cada cenário, sem rede.
O job `checks` executa os quatro cenários no catálogo recém-gerado a 320 px.
O teste fica como modelo em `tools/` porque importa esse catálogo temporário.

No Teams, a configuração de demonstração em `morphix.yaml` apenas simula
avisos para PRs com risco alto e cada nova RC publicada. Uma PR de risco
desconhecido não dispara aviso. O cartão traz um resumo e um botão para
abrir o Studio. Uma nova execução da PR pode repetir o aviso. Uma RC já
registrada com o mesmo SHA não é reenviada, mesmo após uma simulação.

Para testar a entrega em um canal dedicado, configure um fluxo do Teams
Workflows que receba um webhook e publique o cartão adaptável no canal.
Guarde a URL em `MORPHIX_TEAMS_WEBHOOK` apenas em um ambiente de CI protegido.
Nunca disponibilize o segredo a código de PR não confiável. O envio exige
`dry_run: false` e, para PRs, também `MORPHIX_SEND_PR_NOTIFICATIONS=true`.
O piloto mantém a simulação ativa e não injeta o segredo. Confirme o recebimento
no canal e o destino do botão antes de liberar para outras pessoas.
