-- Praca: area central (mapa maior que a tela, testa a camera)
local rows = {}
local W, H = 40, 24
for y = 1, H do
  local r = {}
  for x = 1, W do
    local edge = x == 1 or x == W or y == 1 or y == H
    r[x] = edge and "#" or "."
  end
  rows[y] = r
end
-- porta da casa de Elda no topo, no meio (colunas 19-20)
rows[1][19], rows[1][20] = "C", "C"
-- poco no centro-norte
rows[7][20] = "W"
-- portas para as areas novas
rows[12][1] = "1"
rows[1][9] = "2"
rows[12][40] = "3"
rows[1][31] = "4"
rows[24][20] = "5"
rows[24][35] = "6"
-- alguns obstaculos de teste
for x = 8, 13 do rows[8][x] = "#" end
for y = 12, 17 do rows[y][28] = "#" end
for y = 1, H do rows[y] = table.concat(rows[y]) end

return {
  legend = {
    ["#"] = { solid = true,  color = { 0.18, 0.18, 0.2 }, tile = { "tiles_praca", 2 } },
    ["W"] = { solid = true,  color = { 0.3, 0.3, 0.35 }, tile = { "tiles_praca", 4 } },
    ["."] = { solid = false, color = { 0.22, 0.22, 0.24 }, tile = { "tiles_praca", 1 } },
    ["1"] = { solid = false, color = { 0.45, 0.1, 0.1 }, tile = { "tiles_praca", 3 }, door = { to = "moinho", tx = 2, ty = 11 } },
    ["2"] = { solid = false, color = { 0.45, 0.1, 0.1 }, tile = { "tiles_praca", 3 }, door = { to = "igreja", tx = 12, ty = 15 } },
    ["3"] = { solid = false, color = { 0.45, 0.1, 0.1 }, tile = { "tiles_praca", 3 }, door = { to = "ferraria", tx = 3, ty = 7 } },
    ["4"] = { solid = false, color = { 0.45, 0.1, 0.1 }, tile = { "tiles_praca", 3 }, door = { to = "parteira", tx = 10, ty = 10 } },
    ["5"] = { solid = false, color = { 0.45, 0.1, 0.1 }, tile = { "tiles_praca", 3 }, door = { to = "floresta", tx = 14, ty = 3 } },
    ["6"] = { solid = false, color = { 0.45, 0.1, 0.1 }, tile = { "tiles_praca", 3 }, door = { to = "poco", tx = 12, ty = 2 } },
    ["C"] = { solid = false, color = { 0.45, 0.1, 0.1 }, tile = { "tiles_praca", 3 }, door = { to = "casa", tx = 9, ty = 9 } },
  },
  spawn = { tx = 19, ty = 12 },
  objects = {
    { kind = "npc", id = "aldous", name = "Aldous", tx = 22, ty = 12 },
    { kind = "npc", id = "nell", name = "Nell", tx = 12, ty = 16 },
    { kind = "npc", id = "tobin", name = "Tobin", tx = 30, ty = 18 },
  },
  tiles = rows,
}
