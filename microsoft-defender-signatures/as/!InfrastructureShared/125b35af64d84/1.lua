-- Threat: !InfrastructureShared
-- Name: 125b35af64d84
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0
if this_sigattrlog[4].matched and this_sigattrlog[4].utf8p2 ~= nil and this_sigattrlog[4].utf8p2 ~= "" then
  l_0_0 = this_sigattrlog[4].utf8p2
elseif this_sigattrlog[5].matched and this_sigattrlog[5].utf8p2 ~= nil and this_sigattrlog[5].utf8p2 ~= "" then
  l_0_0 = this_sigattrlog[5].utf8p2
end
local l_0_1
if this_sigattrlog[6].matched and this_sigattrlog[6].utf8p2 ~= nil and this_sigattrlog[6].utf8p2 ~= "" then
  l_0_1 = this_sigattrlog[6].utf8p2
end
if l_0_0 == nil or l_0_1 == nil then
  return mp.CLEAN
end
l_0_0 = l_0_0:lower()
l_0_1 = l_0_1:lower()
local l_0_2 = l_0_0:match("(/[^%s\"']+%.zip)") or l_0_0:match("(/[^%s\"']+%.tar%.gz)") or l_0_0:match("(/[^%s\"']+%.tgz)") or l_0_0:match("(/[^%s\"']+%.tar)")
if l_0_2 == nil then
  return mp.CLEAN
end
if not l_0_2:find("^/tmp/", 1, false) and not l_0_2:find("^/private/tmp/", 1, false) and not l_0_2:find("^/private/var/folders/", 1, false) and not l_0_2:find("^/var/folders/", 1, false) and not l_0_2:find("^/private/var/tmp/", 1, false) and not l_0_2:find("^/var/tmp/", 1, false) and not l_0_2:find("^/users/shared/", 1, false) then
  return mp.CLEAN
end
local l_0_3 = l_0_2:match("[^/]+$")
if l_0_3 == nil or not l_0_1:find(l_0_3, 1, true) then
  return mp.CLEAN
end
local l_0_4 = bm.get_imagepath()
if l_0_4 ~= nil and not l_0_4:lower():find("/osascript$", 1, false) then
  bm.add_related_file(l_0_4)
end
TrackPidAndTechniqueBM("BM", "T1041", "Exfiltration_StealerArchivePost")
addRelatedProcess()
return mp.INFECTED
