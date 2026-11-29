-- Debt of Crows: ponto de entrada
love.graphics.setDefaultFilter("nearest", "nearest")

local screen = require("src.core.screen")
local input = require("src.core.input")
local scene = require("src.core.scene")
local menu = require("src.scenes.menu")

function love.load()
  screen.init(320, 180)
  scene.push(menu)
end

function love.resize(w, h) screen.resize(w, h) end

-- Toque e mouse usam os mesmos handlers (id "mouse" para o mouse)
function love.touchpressed(id, x, y) input.pressed(id, x, y) end
function love.touchmoved(id, x, y) input.moved(id, x, y) end
function love.touchreleased(id, x, y) input.released(id, x, y) end
function love.mousepressed(x, y, b, istouch)
  if not istouch then input.pressed("mouse", x, y) end
end
function love.mousemoved(x, y, dx, dy, istouch)
  if not istouch then input.moved("mouse", x, y) end
end
function love.mousereleased(x, y, b, istouch)
  if not istouch then input.released("mouse", x, y) end
end

function love.keypressed(k) input.key(k) end

function love.update(dt) scene.update(dt) end

function love.draw()
  screen.begin()
  scene.draw()
  screen.finish()
end
