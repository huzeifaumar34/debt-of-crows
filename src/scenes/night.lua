-- Noite (PROVISORIA, marco 4): so fecha o dia e avanca para o seguinte.
-- O confronto, esconder e velas entram no marco 5.
local input = require("src.core.input")
local screen = require("src.core.screen")
local scene = require("src.core.scene")
local assets = require("src.core.assets")
local state = require("src.core.state")
local save = require("src.core.save")

local M = {}
local crows = require("data.crows")

function M.enter() input.flush() end

function M.update(dt)
  local tap = input.takeTap()
  local act = input.takeAction()
  if tap or act then
    if state.s.day >= 7 then
      state.reset()
      scene.switch(require("src.scenes.menu"))
      return
    end
    state.nextDay()
    save.save() -- autosave de manha
    scene.switch(require("src.scenes.day"))
  end
end

function M.draw()
  local lg = love.graphics
  local crow = crows[state.s.day]
  lg.setColor(0.02, 0.02, 0.03)
  lg.rectangle("fill", 0, 0, screen.w, screen.h)
  lg.setFont(assets.font(16))
  lg.setColor(0.69, 0.09, 0.09)
  lg.printf("Noite " .. state.s.day, 0, 40, screen.w, "center")
  lg.setFont(assets.font(8))
  lg.setColor(0.72, 0.72, 0.75)
  if crow then
    local img = assets.image(crow.sprite)
    if img then
      lg.setColor(1, 1, 1)
      lg.draw(img, screen.w / 2 - 16, 70, 0, 2, 2)
    end
    lg.setColor(0.72, 0.72, 0.75)
    lg.printf(crow.name .. " bate a porta.", 0, 124, screen.w, "center")
  end
  lg.setColor(0.48, 0.48, 0.52)
  lg.printf(state.s.day >= 7 and "(fim provisorio - toca para recomecar)" or "(provisorio - toca para o dia seguinte)",
    0, 150, screen.w, "center")
end

return M
