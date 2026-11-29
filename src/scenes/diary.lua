-- Diario: itens do inventario e pistas descobertas
local input = require("src.core.input")
local screen = require("src.core.screen")
local scene = require("src.core.scene")
local assets = require("src.core.assets")
local state = require("src.core.state")

local M = {}
M.closeRect = { x = 292, y = 4, w = 24, h = 24 }

function M.enter() input.flush() end

function M.update(dt)
  local tap = input.takeTap()
  local act = input.takeAction()
  local r = M.closeRect
  if act or (tap and tap.x >= r.x and tap.x <= r.x + r.w and tap.y >= r.y and tap.y <= r.y + r.h) then
    scene.pop()
  end
end

function M.draw()
  local lg = love.graphics
  local s = state.s
  lg.setColor(0.04, 0.04, 0.05, 0.96)
  lg.rectangle("fill", 0, 0, screen.w, screen.h)
  lg.setFont(assets.font(8))
  lg.setColor(0.69, 0.09, 0.09)
  lg.print("Diario", 10, 6)
  lg.print("X", 300, 10)
  lg.setColor(0.48, 0.48, 0.52)
  lg.print("Itens", 10, 24)
  lg.print("Pistas", 120, 24)

  local y = 38
  for _, it in ipairs(s.inventory) do
    local img = it.icon and assets.image(it.icon)
    lg.setColor(1, 1, 1)
    if img then lg.draw(img, 10, y) end
    lg.setColor(0.72, 0.72, 0.75)
    lg.printf(it.name, 30, y + 4, 84)
    y = y + 20
  end
  if #s.inventory == 0 then
    lg.setColor(0.3, 0.3, 0.35)
    lg.print("(vazio)", 10, y)
  end

  y = 38
  lg.setColor(0.72, 0.72, 0.75)
  for _, c in ipairs(s.clues) do
    local _, wrapped = assets.font(8):getWrap(c.text, 190)
    lg.printf("- " .. c.text, 120, y, 190)
    y = y + #wrapped * 10 + 6
  end
  if #s.clues == 0 then
    lg.setColor(0.3, 0.3, 0.35)
    lg.print("(nenhuma ainda)", 120, y)
  end
end

return M
