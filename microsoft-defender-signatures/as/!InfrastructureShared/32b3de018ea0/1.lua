-- Threat: !InfrastructureShared
-- Name: 32b3de018ea0
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = bm.get_connection_string()
local l_0_1
if type(l_0_0) == "string" and #l_0_0 < 2048 then
  l_0_1 = string.match(l_0_0, "DestIp=(%d+%.%d+%.%d+%.%d+);")
end
if l_0_1 ~= nil then
  bm.add_related_string("IISNemesInfraIp", l_0_1, bm.RelatedStringBMReport)
end
TrackPidAndTechniqueBM("BM", "T1071", "IISNemesInfraOut")
return mp.INFECTED
