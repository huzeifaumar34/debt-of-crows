# Debt of Crows

Jogo 2D top-down de mistério e sobrevivência, em estilo conto de fadas sombrio.
Feito em Lua (LÖVE), empacotado em APK via GitHub Actions. Uso pessoal, sem publicação.

---

## 1. Resumo

- **Gênero:** aventura/investigação com stealth, top-down 2D
- **Duração:** cerca de 1h30 para zerar
- **Plataforma:** Android (APK debug)
- **Tom:** fábula cruel. Sem romance, foco em culpa, verdade e medo.
- **Estrutura:** 7 dias e 7 noites, um corvo por noite

## 2. História

Hollowmere é uma vila fundada sobre um pacto antigo. Sete corvos vigiam tudo
de dia. À noite, eles assumem a forma dos mortos que a vila traiu e cobram o
que lhes devem. Ninguém sai de Hollowmere.

**Protagonista: Elda.** Aprendiz de herbalista que volta à vila depois de
anos fora. Não consegue mais sair e descobre que a família dela fez o pacto.

**Casa da Elda:** é o abrigo. Nenhum corvo entra sem ser convidado, mas todos batem na porta.

## 3. Os sete corvos

| # | Corvo | Em vida | Dívida | Como quitar |
|---|-------|---------|--------|-------------|
| 1 | O Moleiro | Afogado no rio | A verdade sobre sua morte | Provar quem o empurrou (diário + corda) |
| 2 | A Parteira | Expulsa, culpada por uma morte | O nome limpo | Achar a prova de que a culpa foi de outro (carta) |
| 3 | A Criança | Deixada na floresta na fome | Ser lembrada | Levar o brinquedo dela a quem a abandonou |
| 4 | O Ferreiro | Teve o martelo roubado | O martelo de volta | Recuperar o martelo (escondido na igreja) |
| 5 | O Padre | Morreu guardando um segredo | Uma confissão em voz alta | Reunir as 3 provas e confessar na praça |
| 6 | A Viúva | O marido foi dado como oferta | O nome dele gravado | Gravar o nome na pedra do Poço |
| 7 | O Fundador | Fez o pacto | O preço do pacto | Dia 7: confronto final, define o final |

Cada corvo visita na noite do seu número. As pistas de um corvo ficam
disponíveis desde o dia dele ou antes, então dá para se adiantar.

## 4. Mundo (áreas)

- Casa da Elda (abrigo, save)
- Praça (central, liga tudo)
- Moinho e Rio
- Igreja e Cemitério
- Ferraria
- Casa da Parteira (abandonada)
- Borda da Floresta
- Poço do Pacto (final)

## 5. NPCs principais

- **Aldous Pike:** dono da estalagem, culpado pela morte do Moleiro, evasivo.
- **Nell Harrow:** costureira, sabe da verdade sobre a Parteira.
- **Tobin:** idoso, irmão da Criança, é quem ainda a lembra.

## 6. Mecânicas

### Dia (exploração)
- Cada dia tem **4 períodos** (manhã, meio-dia, tarde, entardecer).
- Ir para outra área gasta **1 período**. Interagir dentro da área é de graça.
- Conversar, examinar objetos, pegar itens e descobrir pistas.
- O inventário guarda itens e um **diário de pistas** (a base da dedução).

### Noite (tensão)
O corvo do dia bate na porta. O jogador escolhe:
1. **Confrontar:** apresenta o item ou a verdade certa do diário. Acertar quita a dívida.
2. **Esconder:** stealth rápido (segurar o botão e esperar). Adia, mas não quita.

Errar uma apresentação **gasta uma vela**. Sem velas, o dia reinicia da manhã
(autosave), **mantendo as pistas aprendidas**. Isso mantém o jogo justo e zerável.

### Páginas do Pacto
3 páginas escondidas pela vila. Só quem junta todas pode escolher o final "Break".

### Finais
- **Pay:** quita as dívidas honestamente. Os corvos partem, e a vila morre.
- **Flee:** abandona as dívidas e escapa, mas Hollowmere nunca te solta.
- **Break:** com todas as dívidas e as 3 páginas, queima o pacto, e Elda vira o oitavo corvo.

## 7. Arte e áudio

- Pixel art sombria, paleta de preto, cinza e vermelho.
- Resolução interna **320x180**, escalada com filtro `nearest`.
- Começar com **retângulos coloridos** (placeholder) e trocar a arte depois.
- Assets: pacotes CC0 (ex.: Kenney, itch.io) ou arte própria. Conferir a licença de cada um.
- Áudio em `.ogg`: ambiente, porta batendo, corvos. Um tema por fase (dia/noite).

## 8. Controles (toque)

- **Joystick virtual:** metade esquerda da tela.
- **Botão de ação:** canto direito (interagir, confirmar, esconder).
- **Botão de diário:** canto superior.
- Fallback de **mouse e teclado** para testar fora do celular.

---

## 9. Parte técnica

### Stack
- **Lua 5.1 / LuaJIT** com **LÖVE 11.x**
- Sem bibliotecas obrigatórias. Opcional: `anim8` (animação de sprites).
- Mapas em **tabelas Lua** (grids de texto), sem Tiled, para dar para editar no Termux.

### Estrutura de pastas

```
debt-of-crows/
├── main.lua
├── conf.lua
├── src/
│   ├── core/        -- cena, input, save, áudio, assets
│   ├── scenes/      -- menu, day, night, dialogue, ending
│   ├── world/       -- mapa, colisão, entidades, câmera
│   ├── systems/     -- ciclo de dia, diário, inventário, stealth
│   └── ui/          -- joystick, botões, caixas de texto
├── data/
│   ├── crows.lua
│   ├── dialogues.lua
│   ├── items.lua
│   └── maps/        -- um arquivo por área
├── assets/
│   ├── img/
│   ├── sfx/
│   └── music/
└── .github/workflows/build.yml
```

### Arquitetura
- **Máquina de estados** com pilha de cenas (`push`, `pop`, `switch`).
- **Orientado a dados:** corvos, diálogos, itens e mapas ficam em `data/`, então a lógica não muda ao criar conteúdo.
- **Estado global do jogo** (uma tabela só, salva inteira):

```lua
state = {
  day = 1, period = 1, candles = 3,
  inventory = {}, clues = {}, flags = {},
  debts = {},        -- corvos quitados
  pages = 0,         -- páginas do pacto
}
```

### Entrada por toque
- Usar `love.touchpressed`, `love.touchmoved` e `love.touchreleased`, guardando o `id` de cada toque (multitoque: joystick e botão ao mesmo tempo).
- Mapear mouse para os mesmos handlers, para testar no PC.

### Renderização
- Desenhar tudo num `Canvas` 320x180 e escalar com letterbox mantendo proporção.
- `love.graphics.setDefaultFilter("nearest", "nearest")`.

### Save
- Autosave **toda manhã**, via `love.filesystem.write` (serializando a tabela `state`).
- Um slot só. Carregar no menu inicial.

### Colisão e mapa
- Grid de tiles (16x16) com colisão por tile e por caixas (AABB) nas entidades.
- Portas e gatilhos como tiles especiais que levam a outra área.

### Marcos de desenvolvimento
1. **Pipeline primeiro:** tela com um quadrado se movendo, build do APK no Actions e instalação no celular.
2. Movimento, câmera, mapa e joystick virtual.
3. Diálogos, itens, inventário e diário.
4. Ciclo de dia (períodos e áreas).
5. Noite (confronto, esconder, velas).
6. Conteúdo, corvo por corvo (1 a 7).
7. Finais, save, áudio e polimento.

### Build do APK no GitHub Actions

Fluxo: zipar o jogo em `.love`, copiar para o projeto `love-android` e compilar.
**Confira o README do `love-android`**, pois nomes de flavor e versões mudam.

```yaml
name: Build APK
on: [push, workflow_dispatch]

jobs:
  apk:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with: { path: game }

      - name: Empacotar .love
        run: |
          cd game
          zip -9 -r ../game.love . -x ".git/*" ".github/*"

      - uses: actions/checkout@v4
        with:
          repository: love2d/love-android
          submodules: recursive
          path: love-android

      - uses: actions/setup-java@v4
        with: { distribution: temurin, java-version: 17 }

      - name: Embutir jogo e compilar
        run: |
          mkdir -p love-android/app/src/embed/assets
          cp game.love love-android/app/src/embed/assets/game.love
          cd love-android
          chmod +x gradlew
          ./gradlew assembleEmbedNoRecordDebug

      - uses: actions/upload-artifact@v4
        with:
          name: debt-of-crows-apk
          path: love-android/app/build/outputs/apk/**/*.apk
```

Baixar o APK em **Actions → run → Artifacts** e instalar no celular
(ativar "instalar apps desconhecidos").

### Fluxo no Termux
- Editar o código no Termux (vim ou nano), com `git push` para o GitHub.
- Checar sintaxe local: `luac -p arquivo.lua` (ou `luacheck`).
- Testar rodando o APK do Actions no próprio celular.
- Rodar o LÖVE dentro do Debian no Termux exige servidor X e pode não valer o esforço. Um PC resolve o teste rápido, se tiver.

### Riscos
- **Escopo:** conteúdo é o maior trabalho (7 corvos, diálogos, arte). Fechar um corvo por vez.
- **Arte:** usar placeholders até o jogo ficar jogável.
- **Toque:** testar o joystick cedo, pois ele define o "feeling".
- **Build:** versões do `love-android` mudam, então validar o pipeline no marco 1.
