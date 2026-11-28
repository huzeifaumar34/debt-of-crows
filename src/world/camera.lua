-- Camera 2D que segue um alvo e fica dentro do mapa
local M = { x = 0, y = 0 }

function M.follow(tx, ty, mapW, mapH, viewW, viewH)
  local x, y = tx - viewW / 2, ty - viewH / 2
  M.x = math.floor(math.max(0, math.min(mapW - viewW, x)))
  M.y = math.floor(math.max(0, math.min(mapH - viewH, y)))
  -- mapa menor que a vista: centrar
  if mapW < viewW then M.x = -math.floor((viewW - mapW) / 2) end
  if mapH < viewH then M.y = -math.floor((viewH - mapH) / 2) end
end

function M.apply() love.graphics.push(); love.graphics.translate(-M.x, -M.y) end
function M.reset() love.graphics.pop() end

return M
