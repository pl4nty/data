-- Threat: !InfrastructureShared
-- Name: 32b3da9f7027
-- Type: 21

local l_0_0 = this_sigattrlog[1]
if not (l_0_0 and l_0_0.matched) or not l_0_0.utf8p2 then
  return mp.CLEAN
end
bm.add_related_string("AdditionalInfo", l_0_0.utf8p2, bm.RelatedStringBMReport)
return mp.INFECTED
