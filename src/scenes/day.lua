-- Cena de exploracao (dia): jogador, mapa, camera, portas entre areas
local input = require("src.core.input")
local screen = require("src.core.screen")
local map = require("src.world.map")
local camera = require("src.world.camera")
local assets = require("src.core.assets")

local M = {}
local T = map.TILE
local p = { x = 0, y = 0, w = 10, h = 10, speed = 70 }
local cur
local anim = { dir = 1, t = 0, frame = 1 } -- dir: 1 baixo, 2 cima, 3 esquerda, 4 direita

local function enterArea(name, tx, ty)
  cur = map.load(name)
  tx = tx or cur.data.spawn.tx
  ty = ty or cur.data.spawn.ty
  p.x, p.y = tx * T + (T - p.w) / 2, ty * T + (T - p.h) / 2
end

function M.enter() enterArea("casa") end

local function move(dx, dy)
  if dx ~= 0 and not map.boxBlocked(cur, p.x + dx, p.y, p.w, p.h) then p.x = p.x + dx end
  if dy ~= 0 and not map.boxBlocked(cur, p.x, p.y + dy, p.w, p.h) then p.y = p.y + dy end
end

function M.update(dt)
  local ax, ay = input.axis()
  move(ax * p.speed * dt, 0)
  move(0, ay * p.speed * dt)

  if ax ~= 0 or ay ~= 0 then
    if math.abs(ax) > math.abs(ay) then
      anim.dir = ax < 0 and 3 or 4
    else
      anim.dir = ay < 0 and 2 or 1
    end
    anim.t = anim.t + dt
    anim.frame = math.floor(anim.t / 0.15) % 4 + 1
  else
    anim.t, anim.frame = 0, 1
  end

  -- tile do centro do jogador: porta?
  local tx = math.floor((p.x + p.w / 2) / T)
  local ty = math.floor((p.y + p.h / 2) / T)
  local l = cur.data.legend[map.charAt(cur, tx, ty)]
  if l and l.door then enterArea(l.door.to, l.door.tx, l.door.ty) end

  camera.follow(p.x + p.w / 2, p.y + p.h / 2, cur.pxW, cur.pxH, screen.w, screen.h)
end

function M.draw()
  local lg = love.graphics
  camera.apply()
  map.draw(cur, camera.x, camera.y, screen.w, screen.h)
  local img = assets.image("elda")
  local q = assets.quad("elda", anim.frame, anim.dir, 16, 24)
  if img and q then
    lg.setColor(1, 1, 1)
    -- pes do sprite alinhados com a base da caixa de colisao
    lg.draw(img, q, math.floor(p.x + p.w / 2 - 8), math.floor(p.y + p.h - 22))
  else
    lg.setColor(0.8, 0.1, 0.1)
    lg.rectangle("fill", math.floor(p.x), math.floor(p.y), p.w, p.h)
  end
  camera.reset()

  local j = input.joy
  if j.id or j.x ~= 0 then
    lg.setColor(0.5, 0.5, 0.5, 0.4)
    lg.circle("fill", j.ox, j.oy, j.radius)
    lg.setColor(0.8, 0.8, 0.8, 0.8)
    lg.circle("fill", j.ox + j.x * j.radius, j.oy + j.y * j.radius, 8)
  end
  local a = input.action
  lg.setColor(0.6, 0.1, 0.1, a.down and 1 or 0.5)
  lg.circle("fill", a.x, a.y, a.r)
  lg.setColor(1, 1, 1)
  lg.print(cur.name, 4, 4)
end

return M
