-- Canvas interno com letterbox e filtro nearest
local M = { w = 320, h = 180, scale = 1, ox = 0, oy = 0 }

function M.init(w, h)
  M.w, M.h = w, h
  M.canvas = love.graphics.newCanvas(w, h)
  M.canvas:setFilter("nearest", "nearest")
  M.resize(love.graphics.getDimensions())
end

function M.resize(ww, wh)
  M.scale = math.min(ww / M.w, wh / M.h)
  M.ox = math.floor((ww - M.w * M.scale) / 2)
  M.oy = math.floor((wh - M.h * M.scale) / 2)
end

-- pixels da janela -> coordenadas do jogo (320x180)
function M.toGame(x, y)
  return (x - M.ox) / M.scale, (y - M.oy) / M.scale
end

function M.begin()
  love.graphics.setCanvas(M.canvas)
  love.graphics.clear(0.04, 0.04, 0.05)
end

function M.finish()
  love.graphics.setCanvas()
  love.graphics.clear(0, 0, 0)
  love.graphics.setColor(1, 1, 1)
  love.graphics.draw(M.canvas, M.ox, M.oy, 0, M.scale, M.scale)
end

return M
