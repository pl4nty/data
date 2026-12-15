-- Threat: !InfrastructureShared
-- Name: 5b4122d6224a
-- Type: 21

local l_0_0 = nri.GetURI()
if type(l_0_0) ~= "string" then
  return mp.CLEAN
end
local l_0_1, l_0_2 = string.match(l_0_0, "^https?://198%.211%.104%.54([^/]*)/data%.js(.*)$")
if l_0_1 == nil then
  return mp.CLEAN
end
if l_0_1 ~= "" and not string.match(l_0_1, "^:%d%d?%d?%d?%d?$") then
  return mp.CLEAN
end
if l_0_2 ~= "" and string.sub(l_0_2, 1, 1) ~= "?" then
  return mp.CLEAN
end
if string.find(l_0_2, "[%s#]") then
  return mp.CLEAN
end
return mp.INFECTED
