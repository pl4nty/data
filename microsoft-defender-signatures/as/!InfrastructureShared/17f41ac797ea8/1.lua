-- Threat: !InfrastructureShared
-- Name: 17f41ac797ea8
-- Type: 21

local l_0_0 = nri.GetRawRequestBlob()
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = {}
l_0_1.NRI_RequestBlob = tostring(l_0_0)
nri.AddTelemetry(mp.bitor(mp.bitor(nri.Telemetry_HOSTNAME, nri.Telemetry_PATH), nri.Telemetry_QUERY), l_0_1)
return mp.INFECTED
