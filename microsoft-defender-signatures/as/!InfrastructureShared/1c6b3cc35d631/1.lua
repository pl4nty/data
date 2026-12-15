-- Threat: !InfrastructureShared
-- Name: 1c6b3cc35d631
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0
if this_sigattrlog[1].matched then
  l_0_0 = this_sigattrlog[1]
elseif this_sigattrlog[2].matched then
  l_0_0 = this_sigattrlog[2]
elseif this_sigattrlog[3].matched then
  l_0_0 = this_sigattrlog[3]
elseif this_sigattrlog[4].matched then
  l_0_0 = this_sigattrlog[4]
end
if l_0_0 == nil then
  return mp.CLEAN
end
if l_0_0.utf8p2 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.utf8p2)
local l_0_2 = string.match(" " .. l_0_1, "%s%-k%s+(%S+)%s*$")
if l_0_2 ~= "localservicepeernet" and l_0_2 ~= "\"localservicepeernet\"" and l_0_2 ~= "localsystemnetworkrestricted" and l_0_2 ~= "\"localsystemnetworkrestricted\"" then
  return mp.CLEAN
end
local l_0_3
if this_sigattrlog[5].matched then
  l_0_3 = this_sigattrlog[5]
elseif this_sigattrlog[6].matched then
  l_0_3 = this_sigattrlog[6]
elseif this_sigattrlog[7].matched then
  l_0_3 = this_sigattrlog[7]
end
if l_0_3 == nil then
  return mp.CLEAN
end
if l_0_3.utf8p1 == nil then
  return mp.CLEAN
end
local l_0_4
if this_sigattrlog[8].matched then
  l_0_4 = this_sigattrlog[8]
elseif this_sigattrlog[9].matched then
  l_0_4 = this_sigattrlog[9]
end
if l_0_4 == nil then
  return mp.CLEAN
end
if l_0_4.utf8p1 == nil then
  return mp.CLEAN
end
if type(l_0_3.timestamp) ~= "number" then
  return mp.CLEAN
end
if type(l_0_4.timestamp) ~= "number" then
  return mp.CLEAN
end
local l_0_5 = l_0_3.timestamp - l_0_4.timestamp
if l_0_5 < 0 then
  l_0_5 = -l_0_5
end
if 1200000000 < l_0_5 then
  return mp.CLEAN
end
local l_0_6 = MpCommon.PathToWin32Path(l_0_3.utf8p1)
if l_0_6 == nil then
  return mp.CLEAN
end
local l_0_7 = MpCommon.PathToWin32Path(l_0_4.utf8p1)
if l_0_7 == nil then
  return mp.CLEAN
end
l_0_6 = string.lower(l_0_6)
l_0_7 = string.lower(l_0_7)
local l_0_8 = string.match(l_0_6, "^(.*\\)[^\\]+$")
local l_0_9 = string.match(l_0_7, "^(.*\\)[^\\]+$")
if l_0_8 == nil or l_0_9 == nil then
  return mp.CLEAN
end
if l_0_8 ~= l_0_9 then
  return mp.CLEAN
end
local l_0_10 = string.match(l_0_6, "([^\\]+)$")
local l_0_11 = string.match(l_0_7, "([^\\]+)$")
if l_0_10 == "gswin64c.exe" and l_0_11 ~= "gsdll64.dll" then
  return mp.CLEAN
end
if l_0_10 == "ssvagent.exe" and l_0_11 ~= "ssv.dll" then
  return mp.CLEAN
end
TrackPidAndTechniqueBM("BM", "T1574.002", "DllPairStagingCandidate")
return mp.INFECTED
