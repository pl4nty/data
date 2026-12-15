-- Threat: !InfrastructureShared
-- Name: 32b38a830d0a
-- Type: 21

local l_0_0 = string.lower(bm.get_imagepath() or "")
if string.match(l_0_0, "\\system32\\dns%.exe$") or string.find(l_0_0, "\\rave-desktop\\", 1, true) or string.match(l_0_0, "\\rave%.exe$") then
  return mp.CLEAN
end
bm.add_related_string("ArtexInfraDnsSet", "named", bm.RelatedStringBMReport)
return mp.INFECTED
