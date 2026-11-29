-- Casa da Elda (abrigo, save)
return {
  legend = {
    ["#"] = { solid = true,  color = { 0.18, 0.18, 0.2 }, tile = { "tiles_casa", 1 } },
    ["."] = { solid = false, color = { 0.28, 0.24, 0.22 }, tile = { "tiles_casa", 2 } },
    ["P"] = { solid = false, color = { 0.45, 0.1, 0.1 }, tile = { "tiles_casa", 3 }, door = { to = "praca", tx = 19, ty = 2 } },
  },
  spawn = { tx = 9, ty = 5 },
  objects = {
    { kind = "pickup", tx = 4, ty = 3, item = "diario_moleiro", name = "Diario do Moleiro",
      icon = "item_diario", clue = "diario_moleiro",
      text = "O diario do Moleiro fala de uma corda e de uma discussao na noite em que se afogou.",
      say = { { speaker = "Elda", text = "O diario do Moleiro. Fala de uma corda e de alguem no rio." } } },
  },
  tiles = {
    "####################",
    "#..................#",
    "#..................#",
    "#..................#",
    "#..................#",
    "#..................#",
    "#..................#",
    "#..................#",
    "#..................#",
    "#..................#",
    "#########PP#########",
  },
}
