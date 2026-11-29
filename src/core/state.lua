-- Estado global do jogo (uma tabela so, salva inteira)
local M = {}

function M.new()
  return {
    day = 1, period = 1, candles = 3,
    inventory = {},  -- lista de { id, name, icon }
    clues = {},      -- lista de { id, text }
    flags = {},
    debts = {},      -- corvos quitados
    pages = 0,
  }
end

M.s = M.new()
M.DEBUG = true -- toque em "Dia N" avanca o dia (testes ate existir o ciclo de dia)

function M.reset() M.s = M.new() end

function M.hasItem(id)
  for _, it in ipairs(M.s.inventory) do if it.id == id then return true end end
  return false
end

function M.addItem(id, name, icon)
  if not M.hasItem(id) then
    M.s.inventory[#M.s.inventory + 1] = { id = id, name = name, icon = icon }
  end
end

M.PERIODS = { "Manha", "Meio-dia", "Tarde", "Entardecer" }

-- gasta um periodo; devolve true se o dia acabou (anoitece)
function M.spendPeriod()
  M.s.period = M.s.period + 1
  return M.s.period > #M.PERIODS
end

function M.periodName() return M.PERIODS[math.min(M.s.period, #M.PERIODS)] end

-- novo dia: manha, mesmas velas que tem (as velas so repoem ao reiniciar o dia)
function M.nextDay()
  M.s.day = M.s.day + 1
  M.s.period = 1
end

function M.removeItem(id)
  for i, it in ipairs(M.s.inventory) do
    if it.id == id then table.remove(M.s.inventory, i); return true end
  end
  return false
end

function M.hasClue(id)
  for _, c in ipairs(M.s.clues) do if c.id == id then return true end end
  return false
end

function M.addClue(id, text)
  if not M.hasClue(id) then
    M.s.clues[#M.s.clues + 1] = { id = id, text = text }
  end
end

return M
