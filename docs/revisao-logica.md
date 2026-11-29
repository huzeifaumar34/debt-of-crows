# Revisão de lógica, texto e spoilers

## Âmbito

A revisão compara `Debt-of-Crows.md`, `docs/revisao-pistas.md`, os ficheiros existentes em `data/` e, apenas para leitura, a implementação atual em `src/core/state.lua`, `src/scenes/day.lua`, `src/scenes/night.lua`, `src/scenes/ending.lua` e `src/systems/interact.lua`.

Não foram alterados ficheiros de `src/`, `data/clues.lua`, `data/items.lua`, `data/crows.lua` ou `data/interactions.lua`, porque estão fora dos caminhos permitidos nesta tarefa.

## Verificação das regras pedidas

| Regra | O que existe | Resultado |
|---|---|---|
| Diário + corda geram `prova_moleiro` automaticamente | `data/interactions.lua` associa o diário à pista `diario_moleiro` e a corda ao inventário. `src/systems/interact.lua:derive()` acrescenta `prova_moleiro` assim que encontra a pista do diário e o item corda. | **Certo.** A ordem de recolha não importa: a verificação corre depois de cada interação de recolha. |
| Inscrição + altar geram `prova_pacto` | A inscrição (`o`) e o altar (`A`) atribuem pistas distintas. `derive()` cria `prova_pacto` quando ambas existem. As duas pistas estão disponíveis desde o Dia 4. | **Certo.** A prova nasce ao examinar o segundo dos dois elementos. |
| Entregar o brinquedo a Tobin consome o item e dá duas pistas | `npcSpecial("tobin")` verifica que Elda tem `brinquedo_crianca`, remove-o e acrescenta `tobin_confissao` e `crianca_lembrada`. O brinquedo só pode ser recolhido a partir do Dia 3. | **Certo.** A primeira conversa com Tobin enquanto Elda tem o brinquedo é a entrega; não é necessário manter o item depois. |
| Confissão do Padre no Poço da Praça, Dia 5 ou depois, com três provas | `data/interactions.lua` associa o tile `W` da Praça à ação especial `confissao`. `M.confession()` só a aceita a partir do `day_available` de `confissao_padre` (Dia 5) e exige `prova_moleiro`, `carta_parteira` e `prova_pacto`. | **Certo na lógica.** Acrescentei uma fala ao `padre.knock` que identifica explicitamente o local como o poço da Praça; antes, os textos diziam apenas «na praça». |
| Pedra, nome Elias e gravação são três interações no Poço próprio | O tile `S` de `poco` tem `stages = { "obj_poco_pedra", "nome_marido_viuva", "nome_gravado" }`. `useRule()` seleciona a primeira etapa ainda não registada, uma por interação. | **Certo.** 1) examinar a pedra; 2) limpar/ler a inscrição e descobrir Elias; 3) gravar Elias. A limpeza e a leitura estão agrupadas na segunda interação, não constituem uma quarta etapa. |
| Cada pista respeita `day_available` | As interações de tile e as etapas consultam `clueDay()`. Os itens associados a pistas também verificam o dia mínimo. As pistas derivadas dependem de componentes que só podem ser obtidos nos dias próprios. | **Certo para os percursos normais.** Moinho/diário/prova: Dia 1; Parteira/carta: Dia 2; Criança/brinquedo/Tobin/página 2: Dia 3; Igreja/martelo/prova do pacto/página 1: Dia 4; confissão: Dia 5; Viúva/Elias/página 3: Dia 6; círculo/origem: Dia 7. |
| Quatro períodos; cada mudança de área custa um; o quarto encerra o dia | `state.spendPeriod()` é chamado no cruzamento de uma porta, não nas interações. Ao chegar ao quinto valor de `period`, `day.lua` muda para a cena de noite. | **Certo no custo.** Conversas, exames, recolhas e etapas na mesma área não gastam períodos. Há uma ressalva de transição descrita abaixo. |

## Pormenores e pontos que não batem totalmente

### Tobin e o brinquedo

A lógica atual consome o brinquedo e regista as duas pistas na primeira conversa com Tobin enquanto o item está no inventário. Nessa primeira conversa, `npcSpecial()` devolve diálogo próprio; não consulta a tabela `data/dialogues.lua`.

Depois da entrega, o seletor de diálogos pode escolher `tobin.after_clue_brinquedo_crianca`, porque a pista do brinquedo continua no diário. A frase antiga de Elda — «Guarda o brinquedo» — contradizia o consumo do item. Foi substituída por «A lembrança fica. O brinquedo já seguiu.»; as chaves e a estrutura existentes foram mantidas.

### Confissão do Padre

O código usa o tile `W` da Praça como o Poço onde a confissão acontece, e a validação exige as três provas e Dia 5 ou posterior. O texto de `confissao_padre` em `data/clues.lua` dizia apenas «na Praça», o que não contrariava a regra, mas era pouco específico. A fala adicional do Padre deixa claro que a confissão é feita junto ao poço da Praça.

### Três interações no Poço do Pacto

A sequência `S` no mapa `poco` já representa as três interações pedidas. A descrição da segunda pista fala em limpar e ler a inscrição; essas duas ações devem acontecer no mesmo acionamento, que revela o nome Elias. O terceiro acionamento grava o nome e cria `nome_gravado`. Todas as três etapas têm disponibilidade no Dia 6.

### Mudança de área que encerra o quarto período

O custo de período está ligado ao cruzamento de portas. Quando a quarta mudança é iniciada, `day.lua` muda imediatamente para a noite e regressa antes de executar `enterArea()` para o destino. Assim, se a quarta mudança for o regresso à Casa, a noite começa no limiar da porta: a área Casa não chega a ser carregada nessa transição. A cena noturna atual desenha a porta da Casa independentemente do mapa, pelo que o fluxo é visualmente coerente; se a cena vier a depender da área carregada, a chegada à Casa deve ser concluída antes da batida.

O botão de depuração também permite avançar o dia sem percorrer os quatro períodos (`state.DEBUG = true`). Isto é útil em testes, mas tem de ser desativado na versão de jogo normal.

## Disponibilidade e spoilers

- Não encontrei pistas de `data/clues.lua` a serem atribuídas antes do respetivo `day_available` nos percursos normais descritos. As portas de interação verificam o dia antes de examinar, recolher ou avançar uma etapa.
- As falas iniciais de Aldous («O Moleiro não caiu sozinho») e Tobin («Lembro-me do que não fiz») são prenúncios: sugerem culpa, mas não identificam a prova nem revelam a confissão. Mantêm o mistério.
- A fala inicial de Nell dizia que havia uma carta na casa vazia, e a fala de repetição dizia que a carta não fora queimada. Como Nell pode ser abordada na Praça antes do Dia 2, isso antecipava o objeto da pista. Ambas foram tornadas vagas; a carta só é nomeada no conteúdo associado à pista do Dia 2.
- A confissão de Tobin só deve ser mostrada depois da entrega. A lógica garante isso: se Elda ainda tem o brinquedo, `npcSpecial()` trata primeiro a entrega; o diálogo de seguimento é selecionado depois de a pista já existir.
- **Revelação antecipada a assinalar:** `pagina_pacto_3` está disponível no Dia 6 e o seu texto já revela que a família de Elda aceitou pagar o preço do pacto. `origem_pacto` só aparece no Dia 7 e acrescenta que o Fundador incluiu a família entre os guardiões. Portanto, o segredo familiar começa a ser revelado no Dia 6, um dia antes do confronto final. Não é uma pista fora do seu `day_available`; é uma revelação narrativa antecipada. Se a intenção for guardar toda a ligação familiar para o Dia 7, será necessário rever o texto dessa página numa tarefa que permita alterar `data/clues.lua`.
- As falas dos corvos que confirmam cada dívida são apresentadas na noite correspondente; não revelam a resolução de um corvo antes do seu dia.

## Integração com as cenas atuais

1. `src/scenes/night.lua` já carrega `data.night`. Os campos `ui.confront`, `ui.hide`, `ui.candle_lost`, `ui.no_candles`, e as tabelas `hide_ok` e `hide_fail` são consumidos pela cena. Esconder com sucesso adia a cobrança e avança para a manhã seguinte; não quita a dívida. Na noite do Dia 7, esconder leva diretamente ao final Flee.
2. O reinício por falta de velas já respeita a decisão tomada: `restartDay()` repõe `candles = 3` e `period = 1`, grava o estado e regressa à cena diurna sem chamar `state.reset()`. Assim, inventário, pistas e dívidas permanecem. O avanço normal para o dia seguinte também preserva esses dados e mantém as velas restantes.
3. Dois campos pedidos existem, mas ainda não são usados pela cena noturna: `already_paid` não é consultado e `ui.day_restart` não é acrescentado ao diálogo de reinício. No fluxo normal, um corvo quitado não regressa porque o sucesso avança logo para o dia seguinte; a tabela `already_paid` fica disponível para um eventual aviso caso esse fluxo mude.
4. `src/scenes/ending.lua` consome `data.endings[k].lines` e carrega a imagem `end_` + o identificador do final. Os formatos de `pay`, `flee` e `break` e os nomes dos três PNGs correspondem ao que a cena procura.
5. A cena marca a dívida do Fundador como paga antes de abrir a escolha final. `debtsPaid()` conta as outras seis dívidas; por isso, o requisito `>= 6` na escolha representa as seis anteriores mais o Fundador já confrontado, ou seja, as sete dívidas. `pagesCount()` conta os três itens `pagina_pacto_1`, `pagina_pacto_2` e `pagina_pacto_3` no inventário. O contador `state.s.pages` continua sem ser incrementado, mas não é usado para desbloquear Break.
6. Flee está sempre disponível na escolha do Fundador. Pay exige as seis dívidas anteriores e a conclusão correta do confronto com o Fundador. Break exige essas mesmas condições e as três páginas. Isto corresponde às condições narrativas definidas.
7. Há três conteúdos que ainda não são apresentados pelo código atual: `fundador.final_pay`, `fundador.final_flee` e `fundador.final_break` existem em `data/dialogues.lua`, mas `night.lua` muda diretamente para a cena de final e não os consulta; `choice.break_locked` não é mostrado quando o botão Break está desativado; e `ui.day_restart` não é usado no reinício. As chaves foram criadas como pedido, mas precisam de ligação numa revisão de código posterior.
8. `already_paid` também não é consultado pelo código atual. Como o progresso normal avança a noite após uma dívida paga, não há repetição no percurso habitual; a tabela serve como texto de fallback para um fluxo futuro que volte a apresentar um corvo quitado.
9. `title.png` ainda não é carregado por `src/scenes/menu.lua`, que desenha o título com texto. `night_esconder.png` ainda não é carregado por `src/scenes/night.lua`, que mantém `night_porta` como fundo também durante o modo de esconder. `end_pay.png`, `end_flee.png` e `end_break.png` são carregados pela cena de finais.
10. O diálogo do Fundador pede a Elda que vá ao Poço, mas a cena noturna atual mantém o fundo da porta e não transporta a personagem para o mapa `poco`. Se o confronto final tiver de acontecer fisicamente no Poço do Pacto, ainda falta essa transição de cena; a escolha de final é atualmente apresentada na própria cena noturna da porta.

## Notas de formato

- Cada final em `data/endings.lua` contém 10 linhas, dentro do intervalo pedido de 8 a 12.
- `break` é uma palavra reservada de Lua; por isso, a tabela usa a chave `["break"]`. A opção de escolha usa `break_`, conforme o formato pedido.
- `hide_ok`, `hide_fail` e `already_paid` contêm entradas para os sete IDs: `moleiro`, `parteira`, `crianca`, `ferreiro`, `padre`, `viuva` e `fundador`.
