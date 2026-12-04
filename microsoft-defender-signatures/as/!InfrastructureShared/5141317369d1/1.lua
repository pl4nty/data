-- Threat: !InfrastructureShared
-- Name: 5141317369d1
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("User-Agent")
if l_0_0 == nil then
  return mp.CLEAN
end
if string.match(l_0_0, "^Mozilla/5%.0 %(compatible; NeuroSploit%-WebShell/%d+%.%d+%)$") == nil then
  return mp.CLEAN
end
return mp.INFECTED
