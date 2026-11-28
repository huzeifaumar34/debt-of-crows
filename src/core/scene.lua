-- Pilha de cenas: push, pop, switch
local M = { stack = {} }

local function top() return M.stack[#M.stack] end

function M.push(s, ...)
  M.stack[#M.stack + 1] = s
  if s.enter then s.enter(...) end
end

function M.pop()
  local s = table.remove(M.stack)
  if s and s.leave then s.leave() end
end

function M.switch(s, ...)
  M.pop()
  M.push(s, ...)
end

function M.update(dt) local s = top(); if s and s.update then s.update(dt) end end

function M.draw()
  -- desenha de baixo para cima (cenas por cima, como dialogo)
  for _, s in ipairs(M.stack) do if s.draw then s.draw() end end
end

return M
