-- Mapa em grid de texto (tiles 16x16). Dados em data/maps/<nome>.lua
local assets = require("src.core.assets")
local M = { TILE = 16 }

function M.load(name)
  local d = require("data.maps." .. name)
  local map = { name = name, data = d, rows = d.tiles }
  map.h = #map.rows
  map.w = #map.rows[1]
  map.pxW, map.pxH = map.w * M.TILE, map.h * M.TILE
  return map
end

function M.charAt(map, tx, ty)
  local row = map.rows[ty + 1]
  if not row or tx < 0 or tx >= map.w then return "#" end
  return row:sub(tx + 1, tx + 1)
end

function M.isSolid(map, tx, ty)
  local c = M.charAt(map, tx, ty)
  local legend = map.data.legend[c]
  return legend == nil or legend.solid == true
end

-- caixa AABB (x,y,w,h em pixels) bate em algum tile solido?
function M.boxBlocked(map, x, y, w, h)
  local T = M.TILE
  local x0, y0 = math.floor(x / T), math.floor(y / T)
  local x1, y1 = math.floor((x + w - 0.01) / T), math.floor((y + h - 0.01) / T)
  for ty = y0, y1 do
    for tx = x0, x1 do
      if M.isSolid(map, tx, ty) then return true end
    end
  end
  return false
end

function M.draw(map, camX, camY, viewW, viewH)
  local T = M.TILE
  local lg = love.graphics
  local tx0, ty0 = math.floor(camX / T), math.floor(camY / T)
  local tx1, ty1 = math.ceil((camX + viewW) / T), math.ceil((camY + viewH) / T)
  for ty = math.max(0, ty0), math.min(map.h - 1, ty1) do
    for tx = math.max(0, tx0), math.min(map.w - 1, tx1) do
      local l = map.data.legend[M.charAt(map, tx, ty)]
      if l then
        local drawn = false
        if l.tile then
          local img = assets.image(l.tile[1])
          local q = assets.quad(l.tile[1], l.tile[2], 1, T, T)
          if img and q then
            lg.setColor(1, 1, 1)
            lg.draw(img, q, tx * T, ty * T)
            drawn = true
          end
        end
        if not drawn and l.color then
          lg.setColor(l.color)
          lg.rectangle("fill", tx * T, ty * T, T, T)
        end
      end
    end
  end
end

return M
