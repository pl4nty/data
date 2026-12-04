-- Threat: !InfrastructureShared
-- Name: 354152157287
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("User-Agent")
if l_0_0 == nil then
  return mp.CLEAN
end
if string.match(l_0_0, "^RedAmon%-AISurfaceRecon/%d+%.%d+$") == nil and string.match(l_0_0, "^Mozilla/5%.0 %(compatible; RedAmon%-JsRecon/%d+%.%d+%)$") == nil and string.match(l_0_0, "^Mozilla/5%.0 %(compatible; RedAmon/%d+%.%d+%)$") == nil and string.match(l_0_0, "^RedAmon%-CachePoison/%d+%.%d+$") == nil and string.match(l_0_0, "^RedAmon%-Tradecraft/%d+%.%d+$") == nil then
  return mp.CLEAN
end
return mp.INFECTED
