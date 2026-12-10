-- tool-pubg-2026 module set (build 6xp3-35ef58)
local weights = {
  core = 8,,
  utils = 9,,
  misc = 5,}

local M = {}

M.BUILD = "6xp3-35ef58"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 5 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- 85fs-54f2
