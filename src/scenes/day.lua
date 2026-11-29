-- Cena de exploracao (dia): jogador, mapa, camera, portas, objetos e dialogos
local input = require("src.core.input")
local screen = require("src.core.screen")
local map = require("src.world.map")
local camera = require("src.world.camera")
local assets = require("src.core.assets")
local state = require("src.core.state")
local scene = require("src.core.scene")
local dialogue = require("src.scenes.dialogue")
local diary = require("src.scenes.diary")
local dialogues = require("data.dialogues")
local interact = require("src.systems.interact")

local M = {}
local T = map.TILE
local p = { x = 0, y = 0, w = 10, h = 10, speed = 70 }
local cur, objs
local anim = { dir = 1, t = 0, frame = 1 } -- 1 baixo, 2 cima, 3 esquerda, 4 direita
local diaryBtn = { x = 292, y = 4, w = 24, h = 24 }
local dayBtn = { x = 0, y = 0, w = 90, h = 14 } -- so em modo DEBUG

local function enterArea(name, tx, ty)
  cur = map.load(name)
  objs = cur.data.objects or {}
  tx = tx or cur.data.spawn.tx
  ty = ty or cur.data.spawn.ty
  p.x, p.y = tx * T + (T - p.w) / 2, ty * T + (T - p.h) / 2
end

function M.enter()
  state.s.period = state.s.period or 1
  enterArea("casa")
end

local function overlaps(ax, ay, aw, ah, bx, by, bw, bh)
  return ax < bx + bw and bx < ax + aw and ay < by + bh and by < ay + ah
end

local function blockedByObjects(x, y)
  for _, o in ipairs(objs) do
    if o.kind == "npc" and overlaps(x, y, p.w, p.h, o.tx * T + 2, o.ty * T + 6, 12, 10) then
      return true
    end
  end
  return false
end

local function move(dx, dy)
  local nx, ny = p.x + dx, p.y + dy
  if dx ~= 0 and not map.boxBlocked(cur, nx, p.y, p.w, p.h) and not blockedByObjects(nx, p.y) then
    p.x = nx
  end
  if dy ~= 0 and not map.boxBlocked(cur, p.x, ny, p.w, p.h) and not blockedByObjects(p.x, ny) then
    p.y = ny
  end
end

-- alvo interativo mais proximo: NPC ou tile especial
local function nearestTarget()
  local cx, cy = p.x + p.w / 2, p.y + p.h / 2
  local best, bd = nil, 26
  for _, o in ipairs(objs) do
    if o.kind == "npc" then
      local d = math.sqrt((cx - (o.tx * T + 8)) ^ 2 + (cy - (o.ty * T + 8)) ^ 2)
      if d < bd then best, bd = { kind = "npc", o = o, tx = o.tx, ty = o.ty }, d end
    end
  end
  local t = interact.find(cur.name, function(tx, ty) return map.charAt(cur, tx, ty) end, cx, cy)
  if t then
    local d = math.sqrt((cx - (t.tx * T + 8)) ^ 2 + (cy - (t.ty * T + 8)) ^ 2)
    if d < bd then best, bd = { kind = "tile", rule = t.rule, tx = t.tx, ty = t.ty }, d end
  end
  return best
end

local function use(target)
  if target.kind == "npc" then
    local o = target.o
    local lines = interact.npcLines(o.id, dialogues)
    state.s.flags["talked_" .. o.id] = true
    dialogue.start(lines)
  else
    dialogue.start(interact.useRule(target.rule))
  end
end

local function inRect(t, r)
  return t.x >= r.x and t.x <= r.x + r.w and t.y >= r.y and t.y <= r.y + r.h
end

function M.update(dt)
  local tap = input.takeTap()
  local act = input.takeAction()

  if tap and inRect(tap, diaryBtn) then
    scene.push(diary)
    return
  end
  if tap and state.DEBUG and inRect(tap, dayBtn) then
    state.s.day = state.s.day % 7 + 1
    state.s.period = 1
    return
  end
  if act then
    local target = nearestTarget()
    if target then use(target); return end
  end

  local ax, ay = input.axis()
  move(ax * p.speed * dt, 0)
  move(0, ay * p.speed * dt)

  if ax ~= 0 or ay ~= 0 then
    if math.abs(ax) > math.abs(ay) then anim.dir = ax < 0 and 3 or 4
    else anim.dir = ay < 0 and 2 or 1 end
    anim.t = anim.t + dt
    anim.frame = math.floor(anim.t / 0.15) % 4 + 1
  else
    anim.t, anim.frame = 0, 1
  end

  local tx = math.floor((p.x + p.w / 2) / T)
  local ty = math.floor((p.y + p.h / 2) / T)
  local l = cur.data.legend[map.charAt(cur, tx, ty)]
  if l and l.door then
    if state.spendPeriod() then
      scene.switch(require("src.scenes.night"))
      return
    end
    enterArea(l.door.to, l.door.tx, l.door.ty)
  end

  camera.follow(p.x + p.w / 2, p.y + p.h / 2, cur.pxW, cur.pxH, screen.w, screen.h)
end

function M.draw()
  local lg = love.graphics
  camera.apply()
  map.draw(cur, camera.x, camera.y, screen.w, screen.h)

  -- NPCs e jogador por ordem de profundidade (pes mais abaixo ficam por cima)
  local list = {}
  for _, o in ipairs(objs) do
    if o.kind == "npc" then list[#list + 1] = { y = o.ty * T + T, o = o } end
  end
  list[#list + 1] = { y = p.y + p.h, player = true }
  table.sort(list, function(a, b) return a.y < b.y end)

  for _, e in ipairs(list) do
    lg.setColor(1, 1, 1)
    if e.player then
      local img = assets.image("elda")
      local q = assets.quad("elda", anim.frame, anim.dir, 16, 24)
      if img and q then
        lg.draw(img, q, math.floor(p.x + p.w / 2 - 8), math.floor(p.y + p.h - 22))
      else
        lg.setColor(0.8, 0.1, 0.1)
        lg.rectangle("fill", math.floor(p.x), math.floor(p.y), p.w, p.h)
      end
    else
      local o = e.o
      local img = assets.image(o.sprite or ("npc_" .. o.id))
      if img then lg.draw(img, o.tx * T, o.ty * T + T - 24) end
    end
  end

  -- marcador sobre o alvo ao alcance
  local near = nearestTarget()
  if near then
    lg.setColor(0.88, 0.25, 0.25)
    lg.circle("fill", near.tx * T + 8, near.ty * T - (near.kind == "npc" and 22 or 3), 2)
  end
  camera.reset()

  -- interface fixa
  local j = input.joy
  if j.id or j.x ~= 0 then
    lg.setColor(0.5, 0.5, 0.5, 0.4)
    lg.circle("fill", j.ox, j.oy, j.radius)
    lg.setColor(0.8, 0.8, 0.8, 0.8)
    lg.circle("fill", j.ox + j.x * j.radius, j.oy + j.y * j.radius, 8)
  end
  local a = input.action
  local abtn = assets.image("ui_btn_acao")
  lg.setColor(1, 1, 1, a.down and 1 or 0.6)
  if abtn then
    lg.draw(abtn, a.x - 18, a.y - 18)
  else
    lg.setColor(0.6, 0.1, 0.1, a.down and 0.9 or 0.45)
    lg.circle("fill", a.x, a.y, a.r)
  end

  local dbtn = assets.image("ui_btn_diario")
  if dbtn then
    lg.setColor(1, 1, 1)
    lg.draw(dbtn, diaryBtn.x, diaryBtn.y)
  else
    lg.setColor(0.04, 0.04, 0.05, 0.8)
    lg.rectangle("fill", diaryBtn.x, diaryBtn.y, diaryBtn.w, diaryBtn.h)
    lg.setColor(0.48, 0.48, 0.52)
    lg.rectangle("line", diaryBtn.x + 0.5, diaryBtn.y + 0.5, diaryBtn.w - 1, diaryBtn.h - 1)
    local ic = assets.image("item_diario")
    lg.setColor(1, 1, 1)
    if ic then lg.draw(ic, diaryBtn.x + 4, diaryBtn.y + 4) end
  end

  lg.setFont(assets.font(8))
  lg.setColor(0.72, 0.72, 0.75)
  lg.print("Dia " .. state.s.day .. " - " .. state.periodName() .. (state.DEBUG and " *" or ""), 6, 4)
  local vimg = assets.image("ui_vela")
  for i = 1, 3 do
    local lit = i <= state.s.candles
    local q = vimg and assets.quad("ui_vela", lit and 1 or 2, 1, 16, 16)
    if vimg and q then
      lg.setColor(1, 1, 1)
      lg.draw(vimg, q, 4 + (i - 1) * 14, 14)
    else
      lg.setColor(lit and 0.88 or 0.25, lit and 0.25 or 0.25, lit and 0.25 or 0.28)
      lg.rectangle("fill", 6 + (i - 1) * 6, 16, 3, 6)
    end
  end
end

return M
