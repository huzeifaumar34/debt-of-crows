-- Entrada multitoque: guarda cada ponteiro pelo id.
-- Joystick = toque na metade esquerda; botao de acao = canto direito.
local screen = require("src.core.screen")
local M = {}

M.joy = { id = nil, ox = 0, oy = 0, x = 0, y = 0, radius = 28 }
M.action = { x = 270, y = 140, r = 18, id = nil, down = false, hit = false }

local function hitAction(gx, gy)
  local a = M.action
  return (gx - a.x) ^ 2 + (gy - a.y) ^ 2 <= (a.r + 6) ^ 2
end

M.tap = nil

function M.takeTap() local t = M.tap; M.tap = nil; return t end
function M.takeAction() local h = M.action.hit; M.action.hit = false; return h end
function M.flush() M.tap = nil; M.action.hit = false end

function M.key(k)
  if k == "space" or k == "return" or k == "e" then M.action.hit = true end
  if k == "tab" or k == "d" then M.tap = { x = 300, y = 12 } end
end

function M.pressed(id, x, y)
  local gx, gy = screen.toGame(x, y)
  M.tap = { x = gx, y = gy }
  if hitAction(gx, gy) and not M.action.id then
    M.action.id, M.action.down, M.action.hit = id, true, true
  elseif gx < screen.w / 2 and not M.joy.id then
    M.joy.id, M.joy.ox, M.joy.oy, M.joy.x, M.joy.y = id, gx, gy, 0, 0
  end
end

function M.moved(id, x, y)
  if id ~= M.joy.id then return end
  local gx, gy = screen.toGame(x, y)
  local dx, dy = gx - M.joy.ox, gy - M.joy.oy
  local d = math.sqrt(dx * dx + dy * dy)
  if d > M.joy.radius then dx, dy = dx / d * M.joy.radius, dy / d * M.joy.radius end
  M.joy.x, M.joy.y = dx / M.joy.radius, dy / M.joy.radius
end

function M.released(id)
  if id == M.joy.id then M.joy.id, M.joy.x, M.joy.y = nil, 0, 0 end
  if id == M.action.id then M.action.id, M.action.down = nil, false end
end

-- eixo de movimento combinando joystick e teclado
function M.axis()
  local x, y = M.joy.x, M.joy.y
  local kb = love.keyboard
  if kb.isDown("left", "a") then x = x - 1 end
  if kb.isDown("right", "d") then x = x + 1 end
  if kb.isDown("up", "w") then y = y - 1 end
  if kb.isDown("down", "s") then y = y + 1 end
  local d = math.sqrt(x * x + y * y)
  if d > 1 then x, y = x / d, y / d end
  return x, y
end

function M.actionDown()
  return M.action.down or love.keyboard.isDown("space", "return")
end

return M
