-- Threat: !InfrastructureShared
-- Name: ca95fd28a38
-- Type: 21

local l_0_0 = nri.GetRawRequestBlob()
if l_0_0 == nil then
  return mp.CLEAN
end
if string.len(l_0_0) < 28000 then
  return mp.CLEAN
end
local l_0_1 = nri.GetHttpRequestHeader("Content-Type")
if l_0_1 == nil then
  return mp.CLEAN
end
l_0_1 = string.lower(l_0_1)
if not string.find(l_0_1, "application/json", 1, true) then
  return mp.CLEAN
end
if not string.find(l_0_0, "^%[1,\n", 1) then
  return mp.CLEAN
end
if not string.find(l_0_0, "1%]$", 1) then
  return mp.CLEAN
end
local l_0_2, l_0_3 = string.gsub(l_0_0, "%[1,\n", "")
if l_0_3 < 7000 then
  return mp.CLEAN
end
local l_0_4, l_0_5 = string.gsub(l_0_0, "%[", "")
local l_0_6, l_0_7 = string.gsub(l_0_0, "%]", "")
if l_0_5 <= l_0_7 then
  return mp.CLEAN
end
nri.AddTelemetry(mp.bitor(nri.Telemetry_HOSTNAME, nri.Telemetry_PATH), {
  json_depth_fragments = tostring(l_0_3)
})
return mp.INFECTED
