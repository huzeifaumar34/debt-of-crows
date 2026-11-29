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
