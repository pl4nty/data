-- Threat: !InfrastructureShared
-- Name: 35406da502cf
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("X-Forwarded-Host")
local l_0_1 = nri.GetHttpRequestHeader("X-Host")
local l_0_2 = "^airecon%-cache%-%S*$"
if (l_0_0 == nil or string.match(l_0_0, l_0_2) == nil) and (l_0_1 == nil or string.match(l_0_1, l_0_2) == nil) then
  return mp.CLEAN
end
return mp.INFECTED
