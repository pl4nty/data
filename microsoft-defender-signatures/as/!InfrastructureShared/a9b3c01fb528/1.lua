-- Threat: !InfrastructureShared
-- Name: a9b3c01fb528
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = bm.get_imagepath()
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0)
if string.sub(l_0_1, -4) ~= ".exe" then
  return mp.CLEAN
end
if string.find(l_0_1, "\\programdata\\microsoft\\windows defender\\", 1, true) or string.find(l_0_1, "\\programdata\\microsoft\\windows defender advanced threat protection\\", 1, true) then
  return mp.CLEAN
end
local l_0_2, l_0_3 = string.match(l_0_1, "^(.*)\\([^\\]+)$")
if l_0_2 == nil or l_0_3 == nil then
  return mp.CLEAN
end
local l_0_4 = string.match(l_0_2, "\\([^\\]+)$")
if l_0_4 == nil then
  return mp.CLEAN
end
local l_0_5 = string.match(l_0_4, "^_?i(%d%d%d+)") or string.match(l_0_4, "^%a+_i(%d%d%d+)") or string.match(l_0_4, "^a(%d%d%d%d+)$") or string.match(l_0_4, "^zz(%d%d%d+)")
if l_0_5 == nil then
  return mp.CLEAN
end
if string.match(l_0_4, "^i[3-6]86") or string.match(l_0_3, "^mmasetup") or string.match(l_0_3, "^vc_redist") or string.find(l_0_2, "\\lenovo\\", 1, true) or string.find(l_0_2, "\\systemupdate\\", 1, true) then
  return mp.CLEAN
end
local l_0_6 = false
for l_0_7 in string.gmatch(l_0_3, "%d+") do
  if l_0_7 == l_0_5 then
    l_0_6 = true
    break
  end
end
if not l_0_6 then
  return mp.CLEAN
end
bm.add_threat_file(l_0_0)
bm.add_related_file(l_0_0)
bm.add_related_string("ArtexForkWorkspaceId", l_0_5, bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1053.005", "ArtexForkTaskWorkspaceExe")
return mp.INFECTED
