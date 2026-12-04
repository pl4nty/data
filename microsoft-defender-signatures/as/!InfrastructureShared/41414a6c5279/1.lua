-- Threat: !InfrastructureShared
-- Name: 41414a6c5279
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetHttpRequestHeader("User-Agent")
if l_0_0 == nil then
  return mp.CLEAN
end
if string.match(l_0_0, "^Guardian%-CLI/%d+ %(security testing; %+authorized engagement%)$") == nil then
  return mp.CLEAN
end
return mp.INFECTED
