-- Threat: !InfrastructureShared
-- Name: 6bb3ab964332
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0
if this_sigattrlog[1] ~= nil and this_sigattrlog[1].matched then
  l_0_0 = this_sigattrlog[1].utf8p1
elseif this_sigattrlog[2] ~= nil and this_sigattrlog[2].matched then
  l_0_0 = this_sigattrlog[2].utf8p1
end
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0)
local l_0_2 = string.match(l_0_1, "\\([^\\]+)$")
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = string.match(l_0_1, "\\programdata\\(zz%d%d%d%d+probe)\\") or string.match(l_0_1, "\\programdata\\(zz%d%d%d%d+)\\")
local l_0_4 = string.match(l_0_1, "\\temp\\(zz%d%d%d%d+[%w_]*%.ps1)$") or string.match(l_0_1, "\\temp\\(zz%d%d%d%d+[%w_]*%.vbs)$")
if l_0_3 == nil and l_0_4 == nil then
  return mp.CLEAN
end
if l_0_3 ~= nil then
  local l_0_6 = string.match(l_0_2, "^zzd%d*%.dll$") or l_0_2 == "zzd_ran.txt" or string.match(l_0_2, "^bk_.+%.txt$") or string.match(l_0_2, "^cred_") or string.match(l_0_2, "^zz%d%d%d%d+")
  if not l_0_6 then
    return mp.CLEAN
  end
end
bm.add_related_file(l_0_0)
bm.add_related_string("ArtexForkZzArtifact", l_0_2, bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1555", "ArtexForkZzProbeStaging")
add_parents()
return mp.INFECTED
