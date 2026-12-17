-- Threat: !InfrastructureShared
-- Name: 151b3c1930e34
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = string.lower(bm.get_imagepath() or "")
if string.find(l_0_0, "\\system32\\dns.exe", 1, true) then
  return mp.CLEAN
end
local l_0_1
if this_sigattrlog[1].matched then
  l_0_1 = "i.jiancai008.com"
elseif this_sigattrlog[2].matched then
  l_0_1 = "site.jiancai008.com"
elseif this_sigattrlog[3].matched then
  l_0_1 = "ftp.jiancai008.com"
elseif this_sigattrlog[4].matched then
  l_0_1 = "i.zhzy999.net"
elseif this_sigattrlog[5].matched then
  l_0_1 = "x.trustx.cc"
elseif this_sigattrlog[6].matched then
  l_0_1 = "x.tustx.cc"
elseif this_sigattrlog[7].matched then
  l_0_1 = "i.vietnam852.com"
elseif this_sigattrlog[8].matched then
  l_0_1 = "cloud.cliomanager.com"
end
if l_0_1 == nil then
  return mp.CLEAN
end
bm.add_related_string("IISNemesInfraHost", l_0_1, bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1071.004", "IISNemesInfraDns")
return mp.INFECTED
