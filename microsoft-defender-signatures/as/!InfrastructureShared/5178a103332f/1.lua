-- Threat: !InfrastructureShared
-- Name: 5178a103332f
-- Type: 21

local l_0_0 = mp.getfilesize()
if type(l_0_0) ~= "number" or l_0_0 <= 0 or 10485760 <= l_0_0 then
  return mp.CLEAN
end
local l_0_1 = mp.hstr_full_log()
if type(l_0_1) ~= "table" then
  return mp.CLEAN
end

local function l_0_2(l_1_0)
  return type(l_0_1[l_1_0]) == "table" and l_0_1[l_1_0].matched == true
end

if (not l_0_2("CacheKey") or not l_0_2("RequestContext")) and (not l_0_2("ProbeValue") or not l_0_2("ProbeHeader")) then
  return mp.CLEAN
end
return mp.INFECTED
