-- Logica de interacao: examinar, apanhar, pistas derivadas, Tobin, confissao.
-- Cada funcao devolve uma lista de linhas { speaker, text } para a caixa de dialogo.
local state = require("src.core.state")
local items = require("data.items")
local clues = require("data.clues")
local inter = require("data.interactions")

local M = {}

local function elda(text) return { speaker = "Elda", text = text } end

-- parte textos longos em frases, para caberem na caixa
local function chunk(text, max)
  max = max or 110
  local out, cur = {}, ""
  for sentence in (text .. " "):gmatch("(.-[%.%!%?])%s") do
    if cur ~= "" and #cur + #sentence + 1 > max then
      out[#out + 1] = cur
      cur = sentence
    else
      cur = (cur == "") and sentence or (cur .. " " .. sentence)
    end
  end
  if cur ~= "" then out[#out + 1] = cur end
  if #out == 0 then out[1] = text end
  return out
end

local function sayText(lines, text)
  for _, c in ipairs(chunk(text)) do lines[#lines + 1] = elda(c) end
end

local function clueDay(id) return clues[id] and clues[id].day_available or 1 end

-- pistas deduzidas ao juntar duas coisas
local function derive(lines)
  if not state.hasClue("prova_moleiro") and state.hasClue("diario_moleiro") and state.hasItem("corda") then
    state.addClue("prova_moleiro", clues.prova_moleiro.text)
    lines[#lines + 1] = elda("O diario e a corda contam a mesma historia.")
    sayText(lines, clues.prova_moleiro.text)
  end
  if not state.hasClue("prova_pacto") and state.hasClue("obj_igreja_inscricao") and state.hasClue("obj_igreja_altar") then
    state.addClue("prova_pacto", clues.prova_pacto.text)
    lines[#lines + 1] = elda("A inscricao bate com as marcas do altar.")
    sayText(lines, clues.prova_pacto.text)
  end
end

local function examine(lines, id)
  state.addClue(id, clues[id].text)
  sayText(lines, clues[id].text)
end

-- usa uma regra de tile. Devolve as linhas do dialogo.
function M.useRule(rule)
  local lines = {}
  if rule.special == "confissao" then
    return M.confession()
  elseif rule.stages then
    -- primeira etapa ainda nao feita; se todas feitas, repete a ultima
    local target
    for _, id in ipairs(rule.stages) do
      if not state.hasClue(id) then target = id; break end
    end
    target = target or rule.stages[#rule.stages]
    if state.s.day < clueDay(target) then
      lines[1] = elda("Ainda nao percebo o que isto quer dizer.")
      return lines
    end
    if target == "nome_gravado" then
      lines[#lines + 1] = elda("Gravo o nome na pedra, sulco a sulco.")
    elseif target == "nome_marido_viuva" then
      lines[#lines + 1] = elda("Limpo o po da inscricao antiga.")
    end
    examine(lines, target)
    derive(lines)
    return lines
  elseif rule.item then
    local it = items[rule.item]
    local day = rule.day or clueDay(rule.clue)
    if state.s.day < day then
      lines[1] = elda("Ainda nao vejo nada util aqui.")
      return lines
    end
    if state.hasItem(rule.item) then
      lines[1] = elda("Ja apanhei isto.")
      return lines
    end
    state.addItem(rule.item, it.name, it.icon)
    if rule.clue then examine(lines, rule.clue) end
    lines[#lines + 1] = elda("Apanhei: " .. it.name .. ".")
    derive(lines)
    return lines
  elseif rule.clue then
    if state.s.day < clueDay(rule.clue) then
      lines[1] = elda("Nada de especial. Por agora.")
      return lines
    end
    examine(lines, rule.clue)
    derive(lines)
    return lines
  end
  return { elda("...") }
end

-- confissao do Padre, no poco da Praca
function M.confession()
  local lines = {}
  if state.hasClue("confissao_padre") then
    lines[1] = elda("Ja disse a verdade em voz alta. A praca ouviu.")
    return lines
  end
  if state.s.day < clueDay("confissao_padre") then
    lines[1] = elda("O poco esta calado. Ainda nao e o momento de falar.")
    return lines
  end
  local missing = {}
  if not state.hasClue("prova_moleiro") then missing[#missing + 1] = "a morte do Moleiro" end
  if not state.hasClue("carta_parteira") then missing[#missing + 1] = "a inocencia da Parteira" end
  if not state.hasClue("prova_pacto") then missing[#missing + 1] = "o registo do pacto" end
  if #missing > 0 then
    lines[1] = elda("Ainda me faltam provas: " .. table.concat(missing, ", ") .. ".")
    return lines
  end
  lines[1] = elda("Digo-o em voz alta, para que toda a vila oica.")
  sayText(lines, clues.confissao_padre.text)
  state.addClue("confissao_padre", clues.confissao_padre.text)
  return lines
end

-- Tobin: entrega do brinquedo. Devolve linhas ou nil se nao se aplica.
function M.npcSpecial(id)
  if id == "tobin" and state.hasItem("brinquedo_crianca") and not state.hasClue("crianca_lembrada") then
    local lines = {}
    lines[1] = elda("Reconheces isto, Tobin? Tem a tua letra gravada.")
    state.removeItem("brinquedo_crianca")
    state.addClue("tobin_confissao", clues.tobin_confissao.text)
    sayText(lines, clues.tobin_confissao.text)
    state.addClue("crianca_lembrada", clues.crianca_lembrada.text)
    sayText(lines, clues.crianca_lembrada.text)
    return lines
  end
  return nil
end

-- dialogo de NPC: chave after_clue_<pista> tem prioridade (a mais recente do diario)
function M.npcLines(id, dialogues)
  local special = M.npcSpecial(id)
  if special then return special end
  local d = dialogues[id]
  if not d then return { { speaker = id, text = "..." } } end
  local best
  for k, v in pairs(d) do
    local clue = k:match("^after_clue_(.+)$")
    if clue then
      -- aceita o nome curto (ex: diario -> diario_moleiro)
      for i, c in ipairs(state.s.clues) do
        if c.id == clue or c.id:sub(1, #clue) == clue then
          if not best or i > best.i then best = { i = i, lines = v } end
        end
      end
    end
  end
  if best then return best.lines end
  if state.s.flags["talked_" .. id] and d["repeat"] then return d["repeat"] end
  return d.first or { { speaker = id, text = "..." } }
end

-- procura o objeto interativo (tile) mais proximo do jogador
function M.find(mapName, charAt, px, py)
  local rules = inter[mapName]
  if not rules then return nil end
  local T = 16
  local cx, cy = math.floor(px / T), math.floor(py / T)
  local best, bd = nil, 26
  for ty = cy - 2, cy + 2 do
    for tx = cx - 2, cx + 2 do
      local rule = rules[charAt(tx, ty)]
      if rule then
        local d = math.sqrt((px - (tx * T + 8)) ^ 2 + (py - (ty * T + 8)) ^ 2)
        if d < bd then best, bd = { rule = rule, tx = tx, ty = ty }, d end
      end
    end
  end
  return best
end

return M
