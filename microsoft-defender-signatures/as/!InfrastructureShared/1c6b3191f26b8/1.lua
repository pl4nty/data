-- Threat: !InfrastructureShared
-- Name: 1c6b3191f26b8
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0
if this_sigattrlog[4].matched then
  l_0_0 = this_sigattrlog[4]
elseif this_sigattrlog[5].matched then
  l_0_0 = this_sigattrlog[5]
end
if l_0_0 == nil then
  return mp.CLEAN
end
if l_0_0.utf8p1 == nil then
  return mp.CLEAN
end
local l_0_1
if this_sigattrlog[6].matched then
  l_0_1 = this_sigattrlog[6]
elseif this_sigattrlog[7].matched then
  l_0_1 = this_sigattrlog[7]
elseif this_sigattrlog[8].matched then
  l_0_1 = this_sigattrlog[8]
elseif this_sigattrlog[9].matched then
  l_0_1 = this_sigattrlog[9]
end
if l_0_1 == nil then
  return mp.CLEAN
end
if l_0_1.utf8p2 == nil then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1.utf8p2)
local l_0_3 = string.match(" " .. l_0_2, "%s%-k%s+(%S+)%s*$")
if l_0_3 ~= "localservicepeernet" and l_0_3 ~= "\"localservicepeernet\"" and l_0_3 ~= "localsystemnetworkrestricted" and l_0_3 ~= "\"localsystemnetworkrestricted\"" then
  return mp.CLEAN
end
if type(l_0_0.timestamp) ~= "number" then
  return mp.CLEAN
end
if type(l_0_1.timestamp) ~= "number" then
  return mp.CLEAN
end
local l_0_4 = l_0_1.timestamp - l_0_0.timestamp
if l_0_4 < 0 or 1200000000 < l_0_4 then
  return mp.CLEAN
end
local l_0_5 = bm.get_imagepath()
if l_0_5 == nil then
  return mp.CLEAN
end
l_0_5 = MpCommon.PathToWin32Path(l_0_5)
if l_0_5 == nil then
  return mp.CLEAN
end
local l_0_6 = MpCommon.PathToWin32Path(l_0_0.utf8p1)
if l_0_6 == nil then
  return mp.CLEAN
end
l_0_5 = string.lower(l_0_5)
l_0_6 = string.lower(l_0_6)
local l_0_7 = string.match(l_0_5, "^(.*\\)[^\\]+$")
local l_0_8 = string.match(l_0_6, "^(.*\\)[^\\]+$")
if l_0_7 == nil or l_0_8 == nil then
  return mp.CLEAN
end
if l_0_7 ~= l_0_8 then
  return mp.CLEAN
end
local l_0_9 = string.match(l_0_5, "([^\\]+)$")
local l_0_10 = string.match(l_0_6, "([^\\]+)$")
if l_0_9 == "gswin64c.exe" and l_0_10 ~= "gsdll64.dll" then
  return mp.CLEAN
end
if l_0_9 == "ssvagent.exe" and l_0_10 ~= "ssv.dll" then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1574.002", "ServiceStyleChild")
return mp.INFECTED
