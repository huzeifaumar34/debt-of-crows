-- Menu inicial: Novo jogo / Continuar
local input = require("src.core.input")
local screen = require("src.core.screen")
local scene = require("src.core.scene")
local assets = require("src.core.assets")
local state = require("src.core.state")
local save = require("src.core.save")

local M = {}
local btnNew = { x = 100, y = 96, w = 120, h = 24 }
local btnCont = { x = 100, y = 126, w = 120, h = 24 }

local function inRect(t, r)
  return t.x >= r.x and t.x <= r.x + r.w and t.y >= r.y and t.y <= r.y + r.h
end

local function startGame(continue)
  local day = require("src.scenes.day")
  if continue and save.load() then
    -- continua na manha do dia gravado
  else
    state.reset()
    save.save()
  end
  scene.switch(day)
end

function M.enter() input.flush() end

function M.update(dt)
  local tap = input.takeTap()
  local act = input.takeAction()
  local has = save.exists()
  if tap then
    if inRect(tap, btnNew) then startGame(false); return end
    if has and inRect(tap, btnCont) then startGame(true); return end
  end
  if act then startGame(has) end
end

local function button(r, label, enabled)
  local lg = love.graphics
  lg.setColor(0.04, 0.04, 0.05, enabled and 0.9 or 0.5)
  lg.rectangle("fill", r.x, r.y, r.w, r.h)
  lg.setColor(enabled and 0.69 or 0.3, enabled and 0.09 or 0.3, enabled and 0.09 or 0.35)
  lg.rectangle("line", r.x + 0.5, r.y + 0.5, r.w - 1, r.h - 1)
  lg.setColor(enabled and 0.72 or 0.35, enabled and 0.72 or 0.35, enabled and 0.75 or 0.38)
  lg.printf(label, r.x, r.y + 8, r.w, "center")
end

function M.draw()
  local lg = love.graphics
  lg.setColor(0.04, 0.04, 0.05)
  lg.rectangle("fill", 0, 0, screen.w, screen.h)
  lg.setFont(assets.font(24))
  lg.setColor(0.69, 0.09, 0.09)
  lg.printf("Debt of Crows", 0, 30, screen.w, "center")
  lg.setFont(assets.font(8))
  lg.setColor(0.48, 0.48, 0.52)
  lg.printf("Hollowmere nunca te solta.", 0, 66, screen.w, "center")
  button(btnNew, "Novo jogo", true)
  button(btnCont, "Continuar", save.exists())
end

return M
