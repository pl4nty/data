-- Threat: !InfrastructureShared
-- Name: 5f2b37cddf451
-- Type: 21
-- Includes: BMLuaLib, TechniqueTracker

local l_0_0 = bm.get_imagepath()
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0)
if string.sub(l_0_1, -4) ~= ".exe" then
  return mp.CLEAN
end
local l_0_2 = string.match(l_0_1, "\\([^\\]+)$")
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = string.match(l_0_2, "^i%d%d%d+[%w_%-]*%.exe$") or string.match(l_0_2, "^%a+_i%d%d%d+[%w_%-]*%.exe$") or string.match(l_0_2, "^pm_%d%d%d%d+_[%w_]+%.exe$") or string.match(l_0_2, "^a%d%d%d%d%d?%d?%.exe$")
if not l_0_3 then
  return mp.CLEAN
end
if string.match(l_0_2, "^i[3456]86[%-_]") or string.match(l_0_2, "^i%d+%-o%d") then
  return mp.CLEAN
end
local l_0_4 = string.find(l_0_1, "\\windows\\temp\\", 1, true) or string.find(l_0_1, "\\appdata\\local\\temp\\", 1, true) or string.find(l_0_1, "\\programdata\\", 1, true) or string.find(l_0_1, "\\users\\public\\", 1, true) or string.find(l_0_1, "\\inetpub\\", 1, true) or string.find(l_0_1, "\\wwwroot\\", 1, true) or string.find(l_0_1, "\\wp-content\\", 1, true) or string.find(l_0_1, "\\uploads\\", 1, true) or string.find(l_0_1, "\\webapps\\", 1, true) or string.find(l_0_1, "\\htdocs\\", 1, true)
if not l_0_4 then
  return mp.CLEAN
end
local l_0_5 = bm.get_current_process_startup_info()
local l_0_6 = l_0_5 ~= nil and l_0_5.command_line or ""
local l_0_7 = string.match(l_0_6, "(%d+%.%d+%.%d+%.%d+)")
if l_0_7 ~= nil then
  bm.add_related_string("ArtexForkCmdIp", l_0_7, bm.RelatedStringBMReport)
end
bm.add_related_file(l_0_0)
bm.add_related_string("ArtexForkTaskImage", l_0_2, bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1059", "ArtexForkTaskExeLaunch")
add_parents()
return mp.INFECTED
