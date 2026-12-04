-- Threat: !InfrastructureShared
-- Name: 6341de44f6a7
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("User-Agent")
if l_0_0 == nil then
  return mp.CLEAN
end
if l_0_0 ~= "pensar-apex" and string.match(l_0_0, "^Mozilla/5%.0 %(compatible; PensarBot/%d+%.%d+; %+https://pensar%.dev%)$") == nil then
  return mp.CLEAN
end
return mp.INFECTED
