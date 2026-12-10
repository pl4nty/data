-- Threat: !InfrastructureShared
-- Name: 13fb3102c04ab
-- Type: 21

local l_0_0
for l_0_1, l_0_2 in ipairs({
  this_sigattrlog[6] or false,
  this_sigattrlog[7] or false,
  this_sigattrlog[8] or false,
  this_sigattrlog[9] or false,
  this_sigattrlog[10] or false
}) do
  if l_0_2 and l_0_2.matched and l_0_2.utf8p1 then
    l_0_0 = string.lower(l_0_2.utf8p1)
    break
  end
end
if l_0_0 == nil then
  return mp.CLEAN
end
if string.find(l_0_0, "startexperiences", 1, true) then
  return mp.CLEAN
end
local l_0_3 = this_sigattrlog[3]
if l_0_3 and l_0_3.matched and l_0_3.utf8p1 and string.find(string.lower(l_0_3.utf8p1), "\\plesk\\admin\\", 1, true) then
  return mp.CLEAN
end
if string.find(l_0_0, "\\plesk\\admin\\", 1, true) then
  return mp.CLEAN
end
local l_0_4 = string.match(l_0_0, "([^\\]+)$")
if l_0_4 == nil then
  return mp.CLEAN
end
local l_0_5 = string.match(l_0_4, "^artx_?i%d%d%d+_[%w_]+%.%w+$") or string.match(l_0_4, "^artx%d%d+[%w_%-]*%.%w+$") or string.match(l_0_4, "^artex_%x%x%x%x%x%x+%.b64$") or string.match(l_0_4, "^artx_%x%x%x%x%x%x+%.b64$") or string.match(l_0_4, "^pm_i%d%d%d+_[%w_]+%.%w+$") or string.match(l_0_4, "^i%d%d%d+_scan%.%w+$") or string.match(l_0_4, "^i%d%d%d+_probe%.%w+$")
if not l_0_5 then
  return mp.CLEAN
end
bm.add_related_string("ArtexArtifact", l_0_0, bm.RelatedStringBMReport)
return mp.INFECTED
