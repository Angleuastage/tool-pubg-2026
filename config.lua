-- tool-pubg-2026 module set (build 6xp3-35ef58)
local weights = {
  core = 5,,
  utils = 6,,
  misc = 9,}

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
-- grmm-fd05
