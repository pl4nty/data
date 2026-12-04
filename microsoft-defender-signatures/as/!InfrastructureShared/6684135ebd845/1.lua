-- Threat: !InfrastructureShared
-- Name: 6684135ebd845
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0 = {}
local l_0_1 = nri.GetHttpRequestHeader("User-Agent")
if l_0_1 then
  l_0_0.useragent = l_0_1
end
local l_0_2 = nri.GetRawRequestBlob()
if l_0_2 then
  l_0_0.NRI_RequestBlob = tohex(l_0_2)
end
local l_0_3 = nri.GetRawResponseBlob()
if l_0_3 then
  l_0_0.NRI_ResponseBlob = tohex(l_0_3)
end
nri.AddTelemetry(mp.bitor(mp.bitor(nri.Telemetry_HOSTNAME, nri.Telemetry_PATH), nri.Telemetry_QUERY), l_0_0)
return mp.INFECTED
