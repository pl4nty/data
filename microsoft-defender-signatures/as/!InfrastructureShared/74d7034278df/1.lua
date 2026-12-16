-- Threat: !InfrastructureShared
-- Name: 74d7034278df
-- Type: 21

local l_0_0 = mp.GetParentProcInfo()
if type(l_0_0) ~= "table" or type(l_0_0.image_path) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = string.match(string.lower(l_0_0.image_path), "[^\\/]+$")
if l_0_1 ~= "w3wp.exe" then
  return mp.CLEAN
end
return mp.INFECTED
