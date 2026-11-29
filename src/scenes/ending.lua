-- Finais: Pay, Flee, Break. Textos em data/endings.lua (opcional, ha fallback).
local input = require("src.core.input")
local screen = require("src.core.screen")
local scene = require("src.core.scene")
local assets = require("src.core.assets")
local state = require("src.core.state")
local save = require("src.core.save")

local M = {}
local lines, idx, kind

local FALLBACK = {
  pay = { { speaker = "", text = "As dividas foram pagas. Os corvos partem, um a um." },
          { speaker = "", text = "Hollowmere fica em silencio. A vila morre." } },
  flee = { { speaker = "", text = "Elda corre. Deixa as dividas para tras." },
           { speaker = "", text = "Mas Hollowmere nunca a solta." } },
  ["break"] = { { speaker = "", text = "Elda queima o pacto." },
                { speaker = "", text = "As penas cobrem-lhe os bracos. Ela e o oitavo corvo." } },
}

function M.enter(k)
  kind = k
  local ok, endings = pcall(require, "data.endings")
  local e = ok and type(endings) == "table" and endings[k]
  lines = (e and e.lines) or FALLBACK[k] or FALLBACK.flee
  idx = 1
  input.flush()
end

function M.update(dt)
  if input.takeTap() or input.takeAction() then
    idx = idx + 1
    if idx > #lines then
      state.reset()
      save.save()
      scene.switch(require("src.scenes.menu"))
    end
  end
end

function M.draw()
  local lg = love.graphics
  lg.setColor(0.02, 0.02, 0.03)
  lg.rectangle("fill", 0, 0, screen.w, screen.h)
  local img = assets.image("end_" .. kind)
  if img then
    lg.setColor(1, 1, 1, 0.75)
    lg.draw(img, 0, 0)
  end
  local line = lines[idx]
  if not line then return end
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
  lg.print(idx < #lines and ">" or "fim", screen.w - 24, y + 38)
end

return M
