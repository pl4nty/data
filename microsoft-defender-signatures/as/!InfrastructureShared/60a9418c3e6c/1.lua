-- Threat: !InfrastructureShared
-- Name: 60a9418c3e6c
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetRawRequestBlob()
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0)
if not string.find(l_0_1, "%(presentation%s*=%s*http%s*%)") then
  return mp.CLEAN
end
if not string.find(l_0_1, "%(service_name%s*=%s*[^%s%(%)%z]*xdb%s*%)") then
  return mp.CLEAN
end
nri.AddTelemetry(0, {
  request_blob_bytes = tostring(#l_0_0)
})
return mp.INFECTED
