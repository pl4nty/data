-- Threat: !InfrastructureShared
-- Name: 4541775b25a1
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("User-Agent")
if l_0_0 == nil then
  return mp.CLEAN
end
if string.match(l_0_0, "^PentestCopilot/%d+%.%d+$") == nil then
  return mp.CLEAN
end
return mp.INFECTED
