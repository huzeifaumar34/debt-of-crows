-- Carrega imagens e quads (cache). Falha em silencio: devolve nil se faltar o ficheiro.
local M = {}
local images, quads = {}, {}

function M.image(name)
  if images[name] == nil then
    local ok, img = pcall(love.graphics.newImage, "assets/img/" .. name .. ".png")
    if ok then
      img:setFilter("nearest", "nearest")
      images[name] = img
    else
      images[name] = false
    end
  end
  return images[name] or nil
end

-- quad da coluna col, linha row (1-based) numa folha de celulas tw x th
function M.quad(name, col, row, tw, th)
  local key = name .. ":" .. col .. ":" .. row
  if quads[key] == nil then
    local img = M.image(name)
    if not img then
      quads[key] = false
    else
      quads[key] = love.graphics.newQuad((col - 1) * tw, (row - 1) * th, tw, th, img:getDimensions())
    end
  end
  return quads[key] or nil
end

local fonts = {}
function M.font(size)
  if not fonts[size] then
    fonts[size] = love.graphics.newFont(size)
    fonts[size]:setFilter("nearest", "nearest")
  end
  return fonts[size]
end

return M
