-- Threat: !InfrastructureShared
-- Name: 29b3ccb1c57f
-- Type: 21

local l_0_0 = this_sigattrlog[1]
if not (l_0_0 ~= nil and l_0_0.matched) or l_0_0.utf8p2 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.utf8p2)
local l_0_2 = string.match(l_0_1, "/tn%s+\"([^\"]+)\"") or string.match(l_0_1, "/tn%s+(%S+)")
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = string.match(l_0_2, "([^\\]+)$") or l_0_2
if string.match(l_0_3, "^artex") or string.match(l_0_3, "^artx") or string.match(l_0_3, "^arx%d") or string.match(l_0_3, "^pm_i%d") then
  bm.add_related_string("ArtexTaskName", l_0_2, bm.RelatedStringBMReport)
  return mp.INFECTED
end
return mp.CLEAN
