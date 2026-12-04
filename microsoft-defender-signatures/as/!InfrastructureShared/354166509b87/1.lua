-- Threat: !InfrastructureShared
-- Name: 354166509b87
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("User-Agent")
if l_0_0 == nil then
  return mp.CLEAN
end
if string.match(l_0_0, "^dsh%-pentest%-poc/%d+%.%d+$") == nil and string.match(l_0_0, "^Mozilla/5%.0 %(X11; Linux x86_64%) AppleWebKit/[%d%.]+ %(KHTML, like Gecko%) Chrome/[%d%.]+ Safari/[%d%.]+ af%-pentest/%d+%.%d+$") == nil then
  return mp.CLEAN
end
return mp.INFECTED
