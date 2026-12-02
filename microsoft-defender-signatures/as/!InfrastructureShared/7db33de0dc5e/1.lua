-- Threat: !InfrastructureShared
-- Name: 7db33de0dc5e
-- Type: 21
-- Includes: BMLuaLib

local l_0_0 = this_sigattrlog[1]
if isnull(l_0_0.utf8p1) or isnull(l_0_0.utf8p2) then
  return mp.CLEAN
end
local l_0_1, l_0_2, l_0_3 = string.match(l_0_0.utf8p1, "imagename:(.+);targetprocessppid:(%d+):(%d+)$")
if isnull(l_0_2) or isnull(l_0_3) then
  return mp.CLEAN
end
local l_0_4 = string.format("pid:%d,ProcessStart:%s", l_0_2, l_0_3)
local l_0_5 = mp.GetProcessCommandLine(l_0_4)
if l_0_5 then
  bm.add_related_string("bmInfoInjectedProcCommandLine", l_0_5, bm.RelatedStringBMReport)
end
return mp.INFECTED
