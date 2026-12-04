-- Threat: !InfrastructureShared
-- Name: 2540e29cf9da
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("User-Agent")
if l_0_0 ~= "pentestcode" then
  return mp.CLEAN
end
return mp.INFECTED
