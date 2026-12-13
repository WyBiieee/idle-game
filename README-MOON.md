# MOON — versão experimental

Este branch recebe uma implementação maior do protótipo, mantendo a branch `main` intacta.

## Sistemas adicionados

- Progressão de nível com XP acumulado e pontos de atributo.
- Atributos de força, vitalidade e arcano.
- Quatro armas com níveis e custos de melhoria independentes.
- Combate automático contra o inimigo vivo mais próximo.
- Três categorias de inimigos, com vida e recompensas diferentes.
- Resistências elementais.
- Magias de fogo (Q) e gelo (W), consumindo essência e respeitando recargas.
- Menu de personagem com equipamento, atributos e status.
- Salvamento manual com a tecla S ou pelo botão SALVAR, em `moon_save.json`.
- Barras de vida sobre os inimigos.

## Controles

- Combate: automático.
- Q: magia de fogo em área.
- W: magia de gelo em área.
- S: salvar progresso.
- Botão PERSONAGEM: abre/fecha o painel.

## Abrir e testar

1. Abra `idle game.yyp` no GameMaker.
2. Aguarde a importação dos recursos.
3. Execute a Room1.
4. Derrote inimigos, use as magias, gaste pontos de atributo e melhore armas.
5. Salve e reinicie para conferir o carregamento.

## Observações

Esta é uma implementação experimental em andamento. O código foi escrito e enviado pelo conector do GitHub, mas não foi possível compilar ou executar o projeto dentro do GameMaker neste ambiente. A primeira abertura no IDE deve ser tratada como teste de integração; reporte qualquer erro de compilação com o texto exato e a linha indicada.
