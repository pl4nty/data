-- Threat: !InfrastructureShared
-- Name: 99b3455b2802
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0, l_0_1
local l_0_2 = this_sigattrlog[1]
local l_0_3 = this_sigattrlog[2]
if l_0_2 ~= nil and l_0_2.matched and l_0_2.utf8p1 ~= nil then
  l_0_0, l_0_1 = "ca", l_0_2.utf8p1
elseif l_0_3 ~= nil and l_0_3.matched and l_0_3.utf8p1 ~= nil then
  l_0_0, l_0_1 = "index", l_0_3.utf8p1
end
if l_0_1 == nil or 1024 < #l_0_1 then
  return mp.CLEAN
end
local l_0_4 = string.lower(l_0_1)
if string.find(l_0_4, "\\.mitmproxy\\", 1, true) then
  return mp.CLEAN
end
local l_0_5 = string.lower(bm.get_imagepath() or "")
if string.find(l_0_5, "\\go-build", 1, true) and string.match(l_0_5, "%.test%.exe$") or string.match(l_0_5, "\\dllhost%.exe$") then
  return mp.CLEAN
end
local l_0_6 = string.match(l_0_4, "\\traffic\\_ca\\mitmproxy%-ca%-cert%.pem$") or string.match(l_0_4, "\\traffic\\_index\\index%.sqlite$")
if not l_0_6 then
  return mp.CLEAN
end
bm.add_related_string("ArtexRecorderArtifact", l_0_0, bm.RelatedStringBMReport)
bm.add_related_file(l_0_1)
TrackPidAndTechniqueBM("BM", "T1557", "ArtexOperatorRecorder")
return mp.INFECTED
