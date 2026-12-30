-- Threat: !InfrastructureShared
-- Name: 32b3de018ea0
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = string.lower(bm.get_imagepath() or "")
local l_0_1 = string.match(l_0_0, "([^\\/]+)$") or l_0_0
if l_0_1 == "crowdcrawlerworker.exe" or l_0_1 == "skype.async.urlp.consoleapp.exe" or l_0_1 == "virustotalurlprocessed.exe" or l_0_1 == "fdm.exe" or string.find(l_0_0, "\\rave-desktop\\", 1, true) then
  return mp.CLEAN
end
local l_0_2 = bm.get_connection_string()
local l_0_3
if type(l_0_2) == "string" and #l_0_2 < 2048 then
  l_0_3 = string.match(l_0_2, "DestIp=(%d+%.%d+%.%d+%.%d+);")
end
if l_0_3 ~= nil then
  bm.add_related_string("IISNemesInfraIp", l_0_3, bm.RelatedStringBMReport)
end
TrackPidAndTechniqueBM("BM", "T1071", "IISNemesInfraOut")
return mp.INFECTED
