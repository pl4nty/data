-- Threat: !InfrastructureShared
-- Name: 99b353839325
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
if string.find(l_0_1, "/.mitmproxy/", 1, true) then
  return mp.CLEAN
end
local l_0_4 = string.match(l_0_1, "/traffic/_ca/mitmproxy%-ca%-cert%.pem$") or string.match(l_0_1, "/traffic/_index/index%.sqlite$")
if not l_0_4 then
  return mp.CLEAN
end
bm.add_related_string("ArtexRecorderArtifact", l_0_0, bm.RelatedStringBMReport)
bm.add_related_file(l_0_1)
TrackPidAndTechniqueBM("BM", "T1557", "ArtexOperatorRecorder")
return mp.INFECTED
