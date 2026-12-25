-- Threat: !InfrastructureShared
-- Name: aeb32f6a1a85
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = this_sigattrlog[2]
local l_0_1 = this_sigattrlog[3]
if not (l_0_0 and l_0_0.matched and l_0_1) or not l_0_1.matched then
  return mp.CLEAN
end
if type(l_0_0.timestamp) ~= "number" or type(l_0_1.timestamp) ~= "number" then
  return mp.CLEAN
end
if l_0_0.timestamp <= 0 or l_0_1.timestamp < l_0_0.timestamp or l_0_1.timestamp - l_0_0.timestamp > 150000000 then
  return mp.CLEAN
end
bm.add_related_string("IisLoaderChain", "TCP21_Dllhost_15s", bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1105", "IisFtpDllhost")
return mp.INFECTED
