-- Threat: !InfrastructureShared
-- Name: 37a95f83c448
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0 = nri.GetURI()
if type(l_0_0) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = Infrastructure_IISQueryDetails(l_0_0)
if not l_0_1.variant or l_0_1.variant == "" then
  return mp.CLEAN
end
nri.AddTelemetry(mp.bitor(mp.bitor(nri.Telemetry_HOSTNAME, nri.Telemetry_PATH), nri.Telemetry_QUERY))
return mp.INFECTED
