# Mapas e ordem das folhas de tiles

Todas as folhas são PNG horizontais, com tiles de 16×16 px. Índices **1-based**, da esquerda para a direita; X do índice 1 = 0 px, índice 2 = 16 px, etc. Coordenadas dos mapas são zero-based (tx, ty).

| Área | Dimensões (tiles) | Spawn ao entrar | Porta de saída | Destino na Praça |
|---|---:|---:|---:|---:|
| Moinho e Rio | 24×16 | (2,11) | (23,8), direita | (2,11) |
| Igreja e Cemitério | 24×18 | (12,15) | (12,17), baixo | (8,2) |
| Ferraria | 22×14 | (3,7) | (0,7), esquerda | (37,11) |
| Casa da Parteira | 20×14 | (10,10) | (10,13), baixo | (30,2) |
| Borda da Floresta | 28×20 | (14,3) | (14,0), cima | (19,21) |
| Poço do Pacto | 24×18 | (12,2) | (12,0), cima | (34,21) |

## tiles_moinho.png
| Índice | Tile | X |
|---:|---|---:|
| 1 | Chão de terra | 0 |
| 2 | Parede de madeira/pedra | 16 |
| 3 | Porta | 32 |
| 4 | Água do rio | 48 |
| 5 | Corpo do moinho | 64 |
| 6 | Roda do moinho | 80 |
| 7 | Ponte | 96 |
| 8 | Mesa com diário | 112 |
| 9 | Rolo de corda | 128 |
| 10 | Barril/esconderijo | 144 |

## tiles_igreja.png
| Índice | Tile | X |
|---:|---|---:|
| 1 | Chão de pedra | 0 |
| 2 | Parede da igreja | 16 |
| 3 | Porta | 32 |
| 4 | Lápide | 48 |
| 5 | Altar | 64 |
| 6 | Nicho de pedra | 80 |
| 7 | Martelo escondido | 96 |
| 8 | Lápide com inscrição | 112 |
| 9 | Confessionário/esconderijo | 128 |

## tiles_ferraria.png
| Índice | Tile | X |
|---:|---|---:|
| 1 | Chão de pedra/cinza | 0 |
| 2 | Parede de pedra | 16 |
| 3 | Porta | 32 |
| 4 | Forja | 48 |
| 5 | Bigorna | 64 |
| 6 | Carvão | 80 |
| 7 | Bancada | 96 |
| 8 | Saco/esconderijo | 112 |
| 9 | Tenaz e escória | 128 |

## tiles_parteira.png
| Índice | Tile | X |
|---:|---|---:|
| 1 | Chão de tábuas gastas | 0 |
| 2 | Parede da casa | 16 |
| 3 | Porta | 32 |
| 4 | Cama | 48 |
| 5 | Armário | 64 |
| 6 | Mesa com carta | 80 |
| 7 | Biombo | 96 |
| 8 | Prateleira de ervas | 112 |
| 9 | Tábua solta | 128 |

## tiles_floresta.png
| Índice | Tile | X |
|---:|---|---:|
| 1 | Chão de floresta | 0 |
| 2 | Limite de árvores | 16 |
| 3 | Porta | 32 |
| 4 | Árvore | 48 |
| 5 | Silvas | 64 |
| 6 | Tronco caído | 80 |
| 7 | Toco | 96 |
| 8 | Brinquedo da Criança | 112 |
| 9 | Tronco oco/esconderijo | 128 |
| 10 | Pedras do trilho | 144 |

## tiles_poco.png
| Índice | Tile | X |
|---:|---|---:|
| 1 | Chão ritual de pedra | 0 |
| 2 | Parede do santuário | 16 |
| 3 | Porta | 32 |
| 4 | Água escura do poço | 48 |
| 5 | Pedra do pacto | 64 |
| 6 | Pedestal de página | 80 |
| 7 | Círculo ritual | 96 |
| 8 | Raízes | 112 |
| 9 | Velas | 128 |

## Símbolos especiais nos mapas

O símbolo # é parede/limite, o ponto é chão e P é a saída para a Praça. Os símbolos especiais indicam obstáculos, objetos ou esconderijos. As posições de objetos foram marcadas no grid, mas ainda não têm lógica de interação.

| Mapa | Símbolos |
|---|---|
| moinho | ~ água; M moinho; w roda; b ponte; d mesa/diário; r corda; h barril |
| igreja | G lápide; A altar; N nicho; m martelo; o inscrição; s confessionário |
| ferraria | F forja; A bigorna; C carvão; o bancada; h saco; t tenaz/escória |
| parteira | B cama; C armário; l carta; S biombo; H prateleira; f tábua solta |
| floresta | T árvore; b silvas; L tronco caído; s toco; t brinquedo; h tronco oco; p pedras |
| poco | ~ água; S pedra do pacto; p pedestais; R círculo; r raízes; c velas |
