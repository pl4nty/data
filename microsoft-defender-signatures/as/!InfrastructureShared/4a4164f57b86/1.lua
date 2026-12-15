-- Threat: !InfrastructureShared
-- Name: 4a4164f57b86
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("X-ATOUXL")
if type(l_0_0) ~= "string" or #l_0_0 == 0 or 4096 < #l_0_0 or string.find(l_0_0, "[\r\n%z]") then
  return mp.CLEAN
end
if not string.match(string.lower(l_0_0), "^[ \t]*https?://[^/%s?#]%S*[ \t]*$") then
  return mp.CLEAN
end
return mp.INFECTED
