# Revisão de pistas, progressão e custos

## Premissas de cálculo

- Elda começa e termina cada dia na Casa; o corvo da noite bate à porta.
- Cada transição entre áreas custa 1 período. Conversar, examinar, recolher itens, combinar provas e executar ações na mesma área custa 0.
- Nell e Tobin estão na Praça. A confissão do Padre é feita em voz alta na Praça.
- Os custos abaixo são o percurso mínimo para obter os requisitos e regressar à Casa antes da noite.

## Resolução por corvo

| Dia / corvo | Caminho mínimo | Períodos | Requisitos disponíveis | Três velas chegam? |
|---|---|---:|---|---|
| 1 — Moleiro | Casa → Praça → Moinho → Praça → Casa | 4/4 | Diário + corda; cruzar os dois gera prova_moleiro | Sim, desde que os itens e as pistas persistam após o reinício. |
| 2 — Parteira | Casa → Praça (Nell) → Parteira → Praça → Casa | 4/4 | Carta e carta_parteira; a carta prova que a febre começou antes da chegada da Parteira | Sim, com reposição das velas. |
| 3 — Criança | Casa → Praça → Floresta → Praça (entrega a Tobin) → Casa | 4/4 | Brinquedo; a entrega gera tobin_confissao e crianca_lembrada | Sim; a lembrança fica registada mesmo depois de consumir o brinquedo. |
| 4 — Ferreiro | Casa → Praça → Igreja → Praça → Casa | 4/4 | Martelo recuperado e martelo_encontrado | Sim; a página 1 também está na Igreja neste dia. |
| 5 — Padre | Casa → Praça (confissão) → Casa | 2/4 | prova_moleiro (D1), carta_parteira (D2), prova_pacto (D4) e ação confissao_padre na Praça | Sim; sobram 2 períodos. |
| 6 — Viúva | Casa → Praça → Poço → Praça → Casa | 4/4 | Descobrir Elias e gravá-lo na pedra | Sim; a gravação pode ser repetida sem custo de período. |
| 7 — Fundador | Casa → Praça → Poço → Praça → Casa | 4/4 | origem_pacto; as 3 páginas podem já estar recolhidas | Sim; o confronto final deve ocorrer no Poço ou permitir transição noturna sem gastar um quinto período. |

**Total mínimo: 26 de 28 períodos.** Os dois períodos livres ficam no Dia 5. Uma visita opcional à Ferraria no Dia 5 com regresso à Casa consome os quatro períodos desse dia e não bloqueia a confissão, desde que as ações ocorram nas áreas corretas.

## Disponibilidade das pistas

| Pista exigida | Disponível | Corvo que a exige | Resultado |
|---|---:|---|---|
| diario_moleiro e prova_moleiro | Dia 1 | Moleiro (D1), Padre (D5) | A tempo |
| carta_parteira | Dia 2 | Parteira (D2), Padre (D5) | A tempo |
| crianca_lembrada | Dia 3, após entrega | Criança (D3) | A tempo, se Tobin for visitado antes da noite |
| martelo_encontrado | Dia 4 | Ferreiro (D4) | A tempo |
| prova_pacto | Dia 4 | Padre (D5) | A tempo |
| confissao_padre | Dia 5, pela ação na Praça | Padre (D5) | A tempo, requer interação implementada no mesmo dia |
| nome_marido_viuva e nome_gravado | Dia 6 | Viúva (D6) | A tempo |
| origem_pacto | Dia 7 | Fundador (D7) | A tempo |

## As três Páginas do Pacto

- pagina_pacto_1: Igreja, Dia 4, no nicho junto ao altar.
- pagina_pacto_2: Floresta, Dia 3, dentro do tronco oco.
- pagina_pacto_3: Poço, Dia 6, atrás das raízes, junto ao pedestal.

As três podem ser recolhidas até ao Dia 6. São opcionais para os confrontos individuais e obrigatórias, em conjunto com as sete dívidas quitadas, apenas para o final Break. Não devem ser colocadas em requires_items do Fundador, porque isso bloquearia Pay e Flee.

## Velas e reinício

O documento-base diz que uma resposta errada gasta uma vela e que, sem velas, o dia recomeça de manhã preservando as pistas. Não define se as velas voltam a 3 nem se os itens persistem. **Recomendação necessária para manter o jogo justo e zerável:** no reinício, restaurar as 3 velas e preservar inventário, páginas, pistas e dívidas; em alternativa, permitir recuperar itens sem custo e repetir o percurso do dia. Sem reposição de velas, três erros ao longo da campanha deixam a progressão sem recurso para novas tentativas. O mapa e os diálogos não resolvem esta regra.

## Decisões de conteúdo e pontos a confirmar

1. **Tobin como responsável por abandonar a Criança:** o documento identifica-o como irmão e quem ainda se lembra dela, mas não afirma explicitamente que foi ele quem a deixou na floresta. Esta versão assume essa culpa para tornar concreta a ação de levar o brinquedo a quem a abandonou. Pode ser alterada sem mudar o mapa.
2. **Nome do marido da Viúva: Elias.** O documento exige que o nome seja gravado, mas não fornece o nome; Elias é uma escolha de conteúdo.
3. **As três provas do Padre:** prova da morte do Moleiro, carta da Parteira e registo do pacto na Igreja. A confissão é uma ação em voz alta na Praça, não um quarto objeto.
4. **Localização de Nell e Tobin:** ambos ficam narrativamente na Praça, para não exigir uma área nova.
5. **Entrega do brinquedo:** a entrega a Tobin consome o item e regista crianca_lembrada; o confronto verifica a pista, não a posse do brinquedo.
6. **Prova do Moleiro:** recolher diário e corda não deve, por si só, atribuir prova_moleiro; a lógica de interação deve criar a pista derivada quando Elda cruza os dois elementos.
7. **Viúva:** nome_gravado só é registada depois da ação de gravar Elias na pedra, não ao ler o nome.
8. **Fundador:** todos os corvos batem à porta, mas o confronto aponta para o Poço. Se a cena final exigir presença física no Poço, precisa de transição noturna sem gastar um período diário extra.
9. **Poço da Praça e área poco:** o tile W de praca.lua é um poço visual da Praça; a pedra ritual e a gravação pertencem ao mapa separado data/maps/poco.lua. praca.lua não foi alterado.
10. **Objetos dos mapas:** caracteres especiais e descrições em data/clues.lua estão preparados; deteção de interação, recolha, esconderijo e atribuição de pistas ainda precisam de lógica em src/, fora desta tarefa.
11. **Colisão dos objetos:** vários objetos especiais têm solid = true; a interação terá de ser feita a partir de um tile adjacente, ou a lógica de colisão/interação deverá ser revista.

## Conclusão

Com estas premissas, os sete confrontos são resolúveis na noite correta, o Padre tem as três provas antes do Dia 5 e as três páginas estão disponíveis até ao Dia 6. Não encontrei uma pista obrigatória que só apareça depois do confronto que a exige. Os principais riscos são regras ainda não especificadas no documento — reposição das velas e persistência dos itens — e ações que exigem implementação: prova_moleiro, entrega do brinquedo, confissão, gravação do nome e deslocação noturna do Fundador.
