-- Caixa de dialogo: mostra linhas { speaker, text } em sequencia
local input = require("src.core.input")
local screen = require("src.core.screen")
local scene = require("src.core.scene")
local assets = require("src.core.assets")

local M = {}
local lines, idx, onDone

function M.start(l, done)
  scene.push(M, l, done)
end

function M.enter(l, done)
  lines, idx, onDone = l, 1, done
  input.flush()
end

function M.update(dt)
  local tap = input.takeTap()
  local act = input.takeAction()
  if tap or act then
    idx = idx + 1
    if idx > #lines then
      scene.pop()
      if onDone then onDone() end
    end
  end
end

function M.draw()
  local line = lines[idx]
  if not line then return end
  local lg = love.graphics
  local y = screen.h - 56
  lg.setColor(0.04, 0.04, 0.05, 0.92)
  lg.rectangle("fill", 8, y, screen.w - 16, 50)
  lg.setColor(0.48, 0.48, 0.52)
  lg.rectangle("line", 8.5, y + 0.5, screen.w - 17, 49)
  lg.setFont(assets.font(8))
  lg.setColor(0.69, 0.09, 0.09)
  lg.print(line.speaker or "", 14, y + 4)
  lg.setColor(0.72, 0.72, 0.75)
  lg.printf(line.text or "", 14, y + 16, screen.w - 28)
  lg.setColor(0.48, 0.48, 0.52)
  lg.print(idx < #lines and ">" or "x", screen.w - 20, y + 38)
end

return M
