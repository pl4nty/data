-- Threat: !InfrastructureShared
-- Name: 84b3e6fe9549
-- Type: 21

local l_0_0 = string.lower(bm.get_imagepath() or "")
if string.find(l_0_0, "\\rave-desktop\\", 1, true) or string.match(l_0_0, "\\rave%.exe$") then
  return mp.CLEAN
end
if string.match(l_0_0, "\\system32\\dns%.exe$") then
  return mp.CLEAN
end
bm.add_related_string("ArtexInfraDnsSet", "hosted", bm.RelatedStringBMReport)
return mp.INFECTED
