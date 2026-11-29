# Portas que faltam ligar em `data/maps/praca.lua`

A Praça existente tem 40×24 tiles (tx 0..39, ty 0..23). Não foi alterada nesta tarefa. As seis portas abaixo são **propostas de posição no limite da Praça**; cada uma deve usar `tile = { "tiles_praca", 3 }`, ser `solid = false`, e ter o destino indicado. Os destinos são os `spawn` definidos nos mapas novos.

| Área | Posição da porta na Praça (tx, ty) | Destino | Spawn no destino |
|---|---:|---|---:|
| Moinho e Rio | (0, 11) — margem esquerda da Praça | `moinho` | (2, 11) |
| Igreja e Cemitério | (8, 0) — margem superior da Praça | `igreja` | (12, 15) |
| Ferraria | (39, 11) — margem direita da Praça | `ferraria` | (3, 7) |
| Casa da Parteira | (30, 0) — margem superior da Praça | `parteira` | (10, 10) |
| Borda da Floresta | (19, 23) — margem inferior da Praça | `floresta` | (14, 3) |
| Poço do Pacto | (34, 23) — margem inferior da Praça | `poco` | (12, 2) |

## Posições de regresso na Praça

Cada mapa novo já define a sua porta `P` de volta para `praca` com os destinos exatos pedidos:

| Área | Porta de saída dentro da área | Elda reaparece na Praça em (tx, ty) |
|---|---:|---:|
| Moinho e Rio | (23, 8) | (2, 11) |
| Igreja e Cemitério | (12, 17) | (8, 2) |
| Ferraria | (0, 7) | (37, 11) |
| Casa da Parteira | (10, 13) | (30, 2) |
| Borda da Floresta | (14, 0) | (19, 21) |
| Poço do Pacto | (12, 0) | (34, 21) |

Nota: os pontos de retorno ficam duas tiles para dentro, separados da porta de fronteira da Praça, para evitar que a Elda volte a entrar imediatamente na mesma área. A porta da Casa da Elda já existente no topo da Praça deve ser preservada.
