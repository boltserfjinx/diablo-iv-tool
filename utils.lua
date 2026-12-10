-- diablo-iv-tool module set (build nxby-7ae427)
local weights = {
  core = 2,,
  utils = 1,,
  misc = 5,}

local M = {}

M.BUILD = "nxby-7ae427"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 3 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- 295n-622f
