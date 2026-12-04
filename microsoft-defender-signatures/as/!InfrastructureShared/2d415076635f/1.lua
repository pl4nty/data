-- Threat: !InfrastructureShared
-- Name: 2d415076635f
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("User-Agent")
if l_0_0 == nil then
  return mp.CLEAN
end
if string.match(l_0_0, "^ZenAI%-ExploitValidator/%d+%.%d+$") == nil and string.match(l_0_0, "^Zen%-Ai%-Pentest%-Scanner/%d+%.%d+$") == nil and string.match(l_0_0, "^Zen%-Security%-Test/%d+%.%d+$") == nil and string.match(l_0_0, "^Zen%-AI%-Pentest/%d+%.%d+ %(Security Scanner%)$") == nil then
  return mp.CLEAN
end
return mp.INFECTED
