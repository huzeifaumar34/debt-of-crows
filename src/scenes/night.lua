-- Noite: o corvo do dia bate a porta. Confrontar (apresentar provas) ou esconder.
-- Errar uma apresentacao gasta uma vela; sem velas o dia recomeca de manha.
local input = require("src.core.input")
local screen = require("src.core.screen")
local scene = require("src.core.scene")
local assets = require("src.core.assets")
local state = require("src.core.state")
local save = require("src.core.save")
local dialogue = require("src.scenes.dialogue")
local dialogues = require("data.dialogues")
local crows = require("data.crows")

local M = {}
local okN, nightData = pcall(require, "data.night")
if not okN or type(nightData) ~= "table" then nightData = {} end
local okE, endings = pcall(require, "data.endings")
if not okE or type(endings) ~= "table" then endings = {} end

local crow, mode
local sel, entries, page = {}, {}, 0
local PAGE = 8
local hide = {}
local flash = 0

local BTN = {
  confront = { x = 20, y = 140, w = 130, h = 26 },
  hide = { x = 170, y = 140, w = 130, h = 26 },
  prev = { x = 8, y = 152, w = 30, h = 22 },
  next = { x = 42, y = 152, w = 30, h = 22 },
  back = { x = 170, y = 152, w = 60, h = 22 },
  go = { x = 236, y = 152, w = 76, h = 22 },
  pay = { x = 10, y = 120, w = 96, h = 26 },
  flee = { x = 112, y = 120, w = 96, h = 26 },
  brk = { x = 214, y = 120, w = 96, h = 26 },
}

local function ui(key, default)
  return (nightData.ui and nightData.ui[key]) or default
end

local function inRect(t, r)
  return t.x >= r.x and t.x <= r.x + r.w and t.y >= r.y and t.y <= r.y + r.h
end

local function elda(text) return { speaker = "Elda", text = text } end
local function narr(text) return { speaker = "", text = text } end

-- "moleiro.knock" -> dialogues.moleiro.knock
local function lookup(key)
  if not key then return nil end
  local a, b = key:match("^([^.]+)%.(.+)$")
  return a and dialogues[a] and dialogues[a][b]
end

local function crowText(group, default)
  local t = nightData[group] and nightData[group][crow.id]
  return t or default
end

local function pagesCount()
  local n = 0
  for i = 1, 3 do if state.hasItem("pagina_pacto_" .. i) then n = n + 1 end end
  return n
end

local function debtsPaid()
  local n = 0
  for _, c in ipairs(crows) do
    if c.id ~= "fundador" and state.s.debts[c.id] then n = n + 1 end
  end
  return n
end

local function nextMorning()
  if state.s.day >= 7 then
    scene.switch(require("src.scenes.ending"), "flee")
    return
  end
  state.nextDay()
  save.save()
  scene.switch(require("src.scenes.day"))
end

local function restartDay()
  state.s.candles = 3
  state.s.period = 1
  save.save()
  scene.switch(require("src.scenes.day"))
end

-- perde uma vela; devolve linhas extra e se o dia reinicia
local function loseCandle()
  state.s.candles = state.s.candles - 1
  return state.s.candles <= 0
end

local function afterFail(lines)
  lines[#lines + 1] = narr(ui("candle_lost", "Uma vela apaga-se."))
  if loseCandle() then
    lines[#lines + 1] = narr(ui("no_candles", "As velas acabaram. A noite recomeca de manha."))
    dialogue.start(lines, restartDay)
  else
    dialogue.start(lines, function() mode = "choice"; input.flush() end)
  end
end

local function buildEntries()
  entries = {}
  for _, it in ipairs(state.s.inventory) do
    entries[#entries + 1] = { key = "item:" .. it.id, label = "[item] " .. it.name }
  end
  for _, c in ipairs(state.s.clues) do
    local txt = c.text or c.id
    if #txt > 46 then txt = txt:sub(1, 44) .. ".." end
    entries[#entries + 1] = { key = "clue:" .. c.id, label = txt }
  end
end

-- certo se todas as provas exigidas estao selecionadas (com no maximo 1 a mais)
local function evaluate()
  local need = {}
  for _, id in ipairs(crow.requires_items or {}) do need[#need + 1] = "item:" .. id end
  for _, id in ipairs(crow.requires_clues or {}) do need[#need + 1] = "clue:" .. id end
  local chosen = 0
  for _ in pairs(sel) do chosen = chosen + 1 end
  for _, k in ipairs(need) do
    if not sel[k] then return false end
  end
  return chosen <= #need + 1
end

local function startFinalChoice()
  mode = "final"
  input.flush()
end

local function confrontResult(ok)
  if ok then
    state.s.debts[crow.id] = true
    local lines = lookup(crow.dialogue and crow.dialogue.correct) or { narr("O corvo inclina a cabeca.") }
    if crow.id == "fundador" then
      dialogue.start(lines, startFinalChoice)
    else
      dialogue.start(lines, nextMorning)
    end
  else
    local lines = {}
    for _, l in ipairs(lookup(crow.dialogue and crow.dialogue.wrong) or { narr("O corvo nao se move.") }) do
      lines[#lines + 1] = l
    end
    afterFail(lines)
  end
end

local function startHide()
  mode = "hide"
  hide = { prog = 0, gazeAt = 1.0 + love.math.random() * 1.0, gaze = nil, gazeDone = false, need = 3 }
  input.flush()
end

local function hideSuccess()
  local lines = { narr(crowText("hide_ok", "Prendes a respiracao. O corvo vai-se embora, sem divida paga.")) }
  dialogue.start(lines, nextMorning)
end

local function hideFail()
  local lines = { narr(crowText("hide_fail", "O corvo ouve-te respirar. Espreita pela fresta.")) }
  afterFail(lines)
end

function M.enter()
  crow = crows[state.s.day] or crows[#crows]
  mode = "knock"
  sel, page, flash = {}, 0, 0
  input.flush()
  local lines = lookup(crow.dialogue and crow.dialogue.knock) or { narr(crow.name .. " bate a porta.") }
  dialogue.start(lines, function() mode = "choice"; input.flush() end)
end

local function updatePresent()
  local tap = input.takeTap()
  if not tap then return end
  if inRect(tap, BTN.back) then mode = "choice"; return end
  local pages = math.max(1, math.ceil(#entries / PAGE))
  if inRect(tap, BTN.prev) then page = (page - 1) % pages; return end
  if inRect(tap, BTN.next) then page = (page + 1) % pages; return end
  if inRect(tap, BTN.go) then confrontResult(evaluate()); return end
  for i = 1, PAGE do
    local e = entries[page * PAGE + i]
    if e then
      local row = { x = 8, y = 16 + (i - 1) * 16, w = 304, h = 15 }
      if inRect(tap, row) then sel[e.key] = (not sel[e.key]) or nil; return end
    end
  end
end

local function updateHide(dt)
  local h = hide
  local down = input.actionDown()
  if h.gaze then
    h.gaze = h.gaze + dt
    if h.gaze > 0.35 and down then hideFail(); return end
    if h.gaze > 0.9 then h.gaze, h.gazeDone = nil, true end
  elseif down then
    h.prog = h.prog + dt
    if not h.gazeDone and h.prog >= h.gazeAt then h.gaze = 0 end
  else
    h.prog = math.max(0, h.prog - dt * 1.5)
  end
  if h.prog >= h.need then hideSuccess() end
end

function M.update(dt)
  flash = math.max(0, flash - dt)
  if mode == "choice" then
    local tap = input.takeTap()
    local act = input.takeAction()
    if (tap and inRect(tap, BTN.confront)) or act then
      buildEntries(); sel, page = {}, 0; mode = "present"; input.flush()
    elseif tap and inRect(tap, BTN.hide) then
      startHide()
    end
  elseif mode == "present" then
    updatePresent()
  elseif mode == "hide" then
    updateHide(dt)
  elseif mode == "final" then
    local tap = input.takeTap()
    if not tap then return end
    if inRect(tap, BTN.pay) and debtsPaid() >= 6 then
      scene.switch(require("src.scenes.ending"), "pay")
    elseif inRect(tap, BTN.flee) then
      scene.switch(require("src.scenes.ending"), "flee")
    elseif inRect(tap, BTN.brk) and debtsPaid() >= 6 and pagesCount() >= 3 then
      scene.switch(require("src.scenes.ending"), "break")
    end
  end
end

local function button(r, label, enabled)
  local lg = love.graphics
  lg.setColor(0.04, 0.04, 0.05, 0.92)
  lg.rectangle("fill", r.x, r.y, r.w, r.h)
  if enabled == false then lg.setColor(0.3, 0.3, 0.35) else lg.setColor(0.69, 0.09, 0.09) end
  lg.rectangle("line", r.x + 0.5, r.y + 0.5, r.w - 1, r.h - 1)
  if enabled == false then lg.setColor(0.35, 0.35, 0.38) else lg.setColor(0.72, 0.72, 0.75) end
  lg.printf(label, r.x, r.y + (r.h - 8) / 2 - 1, r.w, "center")
end

local function drawCandles()
  local lg = love.graphics
  local img = assets.image("ui_vela")
  for i = 1, 3 do
    local lit = i <= state.s.candles
    local q = img and assets.quad("ui_vela", lit and 1 or 2, 1, 16, 16)
    if img and q then
      lg.setColor(1, 1, 1)
      lg.draw(img, q, 6 + (i - 1) * 18, 6)
    else
      lg.setColor(lit and 0.88 or 0.25, lit and 0.25 or 0.25, lit and 0.25 or 0.28)
      lg.rectangle("fill", 8 + (i - 1) * 10, 8, 5, 12)
    end
  end
end

function M.draw()
  local lg = love.graphics
  lg.setColor(0.02, 0.02, 0.03)
  lg.rectangle("fill", 0, 0, screen.w, screen.h)
  local bg = assets.image("night_porta")
  if bg and mode ~= "present" then
    lg.setColor(1, 1, 1, 0.55)
    lg.draw(bg, 0, 0)
  end
  lg.setFont(assets.font(8))
  drawCandles()
  lg.setColor(0.69, 0.09, 0.09)
  lg.printf("Noite " .. state.s.day, 0, 8, screen.w, "center")

  if mode == "present" then
    lg.setColor(0.04, 0.04, 0.05, 0.96)
    lg.rectangle("fill", 0, 0, screen.w, screen.h)
    lg.setColor(0.69, 0.09, 0.09)
    lg.printf("O que apresentas a " .. crow.name .. "?", 0, 4, screen.w, "center")
    for i = 1, PAGE do
      local e = entries[page * PAGE + i]
      if e then
        local y = 16 + (i - 1) * 16
        lg.setColor(sel[e.key] and 0.25 or 0.1, sel[e.key] and 0.05 or 0.1, sel[e.key] and 0.05 or 0.12)
        lg.rectangle("fill", 8, y, 304, 15)
        lg.setColor(sel[e.key] and 0.88 or 0.72, sel[e.key] and 0.25 or 0.72, sel[e.key] and 0.25 or 0.75)
        lg.print((sel[e.key] and "[x] " or "[ ] ") .. e.label, 12, y + 3)
      end
    end
    if #entries == 0 then
      lg.setColor(0.3, 0.3, 0.35)
      lg.printf("(ainda nao tens nada para apresentar)", 0, 70, screen.w, "center")
    end
    local pages = math.max(1, math.ceil(#entries / PAGE))
    button(BTN.prev, "<")
    button(BTN.next, ">")
    lg.setColor(0.48, 0.48, 0.52)
    lg.print((page + 1) .. "/" .. pages, 80, 158)
    button(BTN.back, "Voltar")
    button(BTN.go, "Apresentar")
    return
  end

  local img = crow and assets.image(crow.sprite)
  if img then
    lg.setColor(1, 1, 1)
    lg.draw(img, screen.w / 2 - 24, 36, 0, 3, 3)
  end
  if crow then
    lg.setColor(0.72, 0.72, 0.75)
    lg.printf(crow.name, 0, 112, screen.w, "center")
  end

  if mode == "choice" then
    button(BTN.confront, ui("confront", "Confrontar"))
    button(BTN.hide, ui("hide", "Esconder"))
  elseif mode == "hide" then
    local h = hide
    lg.setColor(0.2, 0.2, 0.24)
    lg.rectangle("fill", 60, 128, 200, 8)
    lg.setColor(0.69, 0.09, 0.09)
    lg.rectangle("fill", 60, 128, 200 * math.min(1, h.prog / h.need), 8)
    lg.setColor(0.72, 0.72, 0.75)
    if h.gaze then
      lg.setColor(0.88, 0.25, 0.25)
      lg.printf("ELE ESPREITA - SOLTA!", 0, 100, screen.w, "center")
    else
      lg.printf("Segura o botao e nao respires.", 0, 142, screen.w, "center")
    end
    local a = input.action
    lg.setColor(0.6, 0.1, 0.1, input.actionDown() and 0.9 or 0.45)
    lg.circle("fill", a.x, a.y, a.r)
  elseif mode == "final" then
    local ch = endings.choice or {}
    lg.setColor(0.72, 0.72, 0.75)
    lg.printf(ch.prompt or "O Fundador espera a tua escolha.", 0, 100, screen.w, "center")
    button(BTN.pay, ch.pay or "Pagar", debtsPaid() >= 6)
    button(BTN.flee, ch.flee or "Fugir")
    button(BTN.brk, ch.break_ or "Romper", debtsPaid() >= 6 and pagesCount() >= 3)
  end
end

return M
