-- Threat: !InfrastructureShared
-- Name: 122b314b91326
-- Type: 21
-- Includes: TechniqueTracker

if not this_sigattrlog[5].matched then
  return mp.CLEAN
end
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
TrackPidAndTechniqueBM("BM", "T1055", "ServiceStyleRemoteThread")
return mp.INFECTED
