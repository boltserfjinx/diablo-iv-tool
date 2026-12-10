-- diablo-iv-tool module set (build nxby-7ae427)
local weights = {
  core = 1,,
  utils = 6,,
  misc = 5,}

local M = {}

M.BUILD = "nxby-7ae427"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 4 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- ggw7-2c3a
