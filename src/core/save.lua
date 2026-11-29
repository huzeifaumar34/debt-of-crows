-- Save de um slot: serializa a tabela state para um ficheiro Lua
local state = require("src.core.state")
local M = { FILE = "save.lua" }

local function ser(v)
  local t = type(v)
  if t == "table" then
    local parts = {}
    for k, x in pairs(v) do
      local key = type(k) == "string" and string.format("[%q]", k) or "[" .. tostring(k) .. "]"
      parts[#parts + 1] = key .. "=" .. ser(x)
    end
    return "{" .. table.concat(parts, ",") .. "}"
  elseif t == "string" then
    return string.format("%q", v)
  else
    return tostring(v)
  end
end

function M.exists()
  return love.filesystem.getInfo(M.FILE) ~= nil
end

function M.save()
  local ok = pcall(love.filesystem.write, M.FILE, "return " .. ser(state.s))
  return ok
end

function M.load()
  if not M.exists() then return false end
  local ok, chunk = pcall(love.filesystem.load, M.FILE)
  if not ok or not chunk then return false end
  local ok2, data = pcall(chunk)
  if not ok2 or type(data) ~= "table" then return false end
  -- preenche com os valores por omissao (compatibilidade com saves antigos)
  local base = state.new()
  for k, v in pairs(base) do
    if data[k] == nil then data[k] = v end
  end
  state.s = data
  return true
end

return M
