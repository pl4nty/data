-- Threat: !InfrastructureShared
-- Name: 3b41cd8019e6
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("User-Agent")
if l_0_0 == nil then
  return mp.CLEAN
end
if string.match(l_0_0, "^HexStrike%-HTTP%-Framework/%d+%.%d+ %(Advanced Security Testing%)$") == nil and string.match(l_0_0, "^HexStrike%-BrowserAgent/%d+%.%d+ %(Security Testing%)$") == nil then
  return mp.CLEAN
end
return mp.INFECTED
