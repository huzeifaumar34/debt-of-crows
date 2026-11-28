-- Marco 1: quadrado que se move, para validar pipeline, toque e APK
local input = require("src.core.input")
local screen = require("src.core.screen")
local M = {}
local p = { x = 160, y = 90, size = 10, speed = 70 }

function M.load() end

function M.update(dt)
  local ax, ay = input.axis()
  p.x = math.max(0, math.min(screen.w - p.size, p.x + ax * p.speed * dt))
  p.y = math.max(0, math.min(screen.h - p.size, p.y + ay * p.speed * dt))
end

function M.draw()
  local lg = love.graphics
  lg.setColor(0.75, 0.1, 0.1)
  lg.rectangle("fill", p.x, p.y, p.size, p.size)
  -- joystick
  local j = input.joy
  if j.id or j.x ~= 0 then
    lg.setColor(0.5, 0.5, 0.5, 0.4)
    lg.circle("fill", j.ox, j.oy, j.radius)
    lg.setColor(0.8, 0.8, 0.8, 0.8)
    lg.circle("fill", j.ox + j.x * j.radius, j.oy + j.y * j.radius, 8)
  end
  -- botao de acao
  local a = input.action
  lg.setColor(0.6, 0.1, 0.1, a.down and 1 or 0.5)
  lg.circle("fill", a.x, a.y, a.r)
  lg.setColor(1, 1, 1)
  lg.print("Debt of Crows - marco 1", 4, 4)
end

return M
