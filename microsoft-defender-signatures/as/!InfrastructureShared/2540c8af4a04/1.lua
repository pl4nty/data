-- Threat: !InfrastructureShared
-- Name: 2540c8af4a04
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("X-NeuroSploit-Scan")
if l_0_0 == nil then
  return mp.CLEAN
end
if string.match(l_0_0, "^%S+$") == nil then
  return mp.CLEAN
end
return mp.INFECTED
