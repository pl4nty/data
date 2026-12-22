-- Threat: !InfrastructureShared
-- Name: 32b3c4b1f40d
-- Type: 21

local l_0_0 = string.lower(bm.get_imagepath() or "")
local l_0_1 = string.match(l_0_0, "([^\\]+)$") or l_0_0
if l_0_1 == "brooklyngatewayservice.exe" or l_0_1 == "tcpbridge.exe" or string.find(l_0_0, "\\svcfab\\_app\\", 1, true) then
  return mp.CLEAN
end
return mp.INFECTED
