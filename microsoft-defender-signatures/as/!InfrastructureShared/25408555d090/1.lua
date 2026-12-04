-- Threat: !InfrastructureShared
-- Name: 25408555d090
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("User-Agent")
if l_0_0 ~= "RAPTOR Security Scanner (Authorized Testing)" then
  return mp.CLEAN
end
return mp.INFECTED
