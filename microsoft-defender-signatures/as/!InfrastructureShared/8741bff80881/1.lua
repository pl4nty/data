-- Threat: !InfrastructureShared
-- Name: 8741bff80881
-- Type: 21

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetRawRequestBlob()
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0)
local l_0_2 = "aws"
local l_0_3 = string.match(l_0_1, "^authorization:[ \t]*aws[ \t]+()\":") or string.match(l_0_1, "\r\nauthorization:[ \t]*aws[ \t]+()\":")
if l_0_3 == nil then
  l_0_2 = "basic"
  l_0_3 = string.match(l_0_1, "^authorization:[ \t]*basic[ \t]+()") or string.match(l_0_1, "\r\nauthorization:[ \t]*basic[ \t]+()")
end
if l_0_3 == nil then
  return mp.CLEAN
end
local l_0_4 = string.sub(l_0_0, l_0_3)
if l_0_2 == "basic" then
  local l_0_5 = string.match(l_0_4, "^([A-Za-z0-9+/]+=?=?)[ \t]*\r\n")
  if l_0_5 == nil then
    return mp.CLEAN
  end
  if #l_0_5 % 4 ~= 0 then
    return mp.CLEAN
  end
  l_0_4 = MpCommon.Base64Decode(l_0_5)
  if not l_0_4 then
    return mp.CLEAN
  end
end
if string.sub(l_0_4, 1, 2) ~= "\":" then
  return mp.CLEAN
end
nri.AddTelemetry(0, {
  request_blob_bytes = tostring(#l_0_0),
  auth_scheme = l_0_2
})
return mp.INFECTED
