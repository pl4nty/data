-- Threat: !InfrastructureShared
-- Name: 2540a9e0f447
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("User-Agent")
if l_0_0 ~= "pentest-ai/authscan (+https://pentestai.xyz)" then
  return mp.CLEAN
end
return mp.INFECTED
