-- Threat: !InfrastructureShared
-- Name: d6b3366d854b
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0
if this_sigattrlog[1].matched then
  l_0_0 = "168.144.137.247"
elseif this_sigattrlog[2].matched then
  l_0_0 = "95.214.181.14"
elseif this_sigattrlog[3].matched then
  l_0_0 = "103.213.248.178"
elseif this_sigattrlog[4].matched then
  l_0_0 = "172.86.85.103"
elseif this_sigattrlog[5].matched then
  l_0_0 = "159.223.113.160"
end
if l_0_0 == nil then
  return mp.CLEAN
end
bm.add_related_string("IISNemesExploitSrcIp", l_0_0, bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1190", "IISNemesExploitSrc")
return mp.INFECTED
