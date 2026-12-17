-- Threat: !InfrastructureShared
-- Name: 9eb380c80034
-- Type: 21

local l_0_0 = ""
local l_0_1 = ""
if this_sigattrlog[2].matched and this_sigattrlog[2].utf8p1 ~= nil then
  l_0_0 = MpCommon.PathToWin32Path(string.lower(this_sigattrlog[2].utf8p1))
end
if this_sigattrlog[3].matched and this_sigattrlog[3].utf8p1 ~= nil then
  l_0_1 = MpCommon.PathToWin32Path(string.lower(this_sigattrlog[3].utf8p1))
end
if l_0_0 and l_0_1 then
  bm.add_related_string("jFile", tostring(l_0_0), bm.RelatedStringBMReport)
  bm.add_related_string("wFile", tostring(l_0_1), bm.RelatedStringBMReport)
  return mp.INFECTED
end
return mp.CLEAN
