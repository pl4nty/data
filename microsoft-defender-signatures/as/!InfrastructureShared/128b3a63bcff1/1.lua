-- Threat: !InfrastructureShared
-- Name: 128b3a63bcff1
-- Type: 21

local l_0_0 = bm.get_connection_string()
local l_0_1
if l_0_0 ~= nil then
  l_0_1 = string.match(l_0_0, "DestIp=([%d%.]+);")
end
if l_0_1 ~= nil then
  bm.add_related_string("ArtexInfraRemoteIp", l_0_1, bm.RelatedStringBMReport)
end
bm.add_related_string("ArtexInfraTier", "T1-outbound", bm.RelatedStringBMReport)
return mp.INFECTED
