-- Threat: !InfrastructureShared
-- Name: 3da4161cb627c
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0
if this_sigattrlog[6].matched or this_sigattrlog[7].matched or this_sigattrlog[8].matched or this_sigattrlog[9].matched or this_sigattrlog[10].matched or this_sigattrlog[11].matched or this_sigattrlog[12].matched or this_sigattrlog[13].matched or this_sigattrlog[14].matched or this_sigattrlog[15].matched or this_sigattrlog[16].matched or this_sigattrlog[17].matched then
  l_0_0 = "ARTEX-marker"
elseif this_sigattrlog[1].matched or this_sigattrlog[18].matched or this_sigattrlog[19].matched then
  l_0_0 = "hexstrike"
elseif this_sigattrlog[2].matched or this_sigattrlog[20].matched or this_sigattrlog[21].matched then
  l_0_0 = "cyberstrike"
elseif this_sigattrlog[3].matched or this_sigattrlog[22].matched or this_sigattrlog[23].matched then
  l_0_0 = "pentagi"
elseif this_sigattrlog[4].matched or this_sigattrlog[24].matched or this_sigattrlog[25].matched then
  l_0_0 = "cairn-worker"
elseif this_sigattrlog[5].matched then
  l_0_0 = "antifox"
end
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = {framework = l_0_0}
local l_0_2 = nri.GetHttpRequestHeader("User-Agent")
if type(l_0_2) == "string" and l_0_2 ~= "" then
  l_0_1.useragent = string.sub(l_0_2, 1, 512)
  l_0_1.useragent_truncated = tostring(512 < #l_0_2)
end
local l_0_4 = 512
local l_0_5 = nri.GetRawRequestBlob()
l_0_1.request_blob_available = tostring(type(l_0_5) == "string")
if type(l_0_5) == "string" then
  l_0_1.NRI_RequestBlob = tohex(string.sub(l_0_5, 1, l_0_4))
  l_0_1.request_blob_bytes = tostring(#l_0_5)
  l_0_1.request_blob_truncated = tostring(l_0_4 < #l_0_5)
end
local l_0_8 = nri.GetRawResponseBlob()
l_0_1.response_blob_available = tostring(type(l_0_8) == "string")
if type(l_0_8) == "string" then
  l_0_1.NRI_ResponseBlob = tohex(string.sub(l_0_8, 1, l_0_4))
  l_0_1.response_blob_bytes = tostring(#l_0_8)
  l_0_1.response_blob_truncated = tostring(l_0_4 < #l_0_8)
end
nri.AddTelemetry(mp.bitor(mp.bitor(nri.Telemetry_HOSTNAME, nri.Telemetry_PATH), nri.Telemetry_QUERY), l_0_1)
return mp.INFECTED
