-- Threat: !InfrastructureShared
-- Name: 35b417b646a3f
-- Type: 21
-- Includes: BMLuaLib

local l_0_0 = nri.GetRawRequestBlob()
local l_0_1 = nri.GetRawResponseBlob()
if (l_0_0 == nil or l_0_0 == "") and (l_0_1 == nil or l_0_1 == "") then
  return mp.CLEAN
end
local l_0_2 = {
  "%e2%80%9c",
  "%e2%80%9d",
  "%e2%80%a8",
  "%u201c",
  "%u201d",
  "%u2028"
}
local l_0_3 = {
  "/.../",
  "..?\\",
  "\\..\\"
}

local function l_0_4(l_1_0)
  if l_1_0 == nil or l_1_0 == "" then
    return false
  end
  local l_1_1 = string.lower(l_1_0)
  if not contains(l_1_1, l_0_2, true) then
    return false
  end
  if not contains(l_1_1, l_0_3, true) then
    return false
  end
  return true
end

local l_0_5 = l_0_4(l_0_0)
local l_0_6 = l_0_4(l_0_1)
if not l_0_5 and not l_0_6 then
  return mp.CLEAN
end
local l_0_7 = l_0_5 and "request" or "response"
if l_0_5 and l_0_6 then
  l_0_7 = "request,response"
end
nri.AddTelemetry(nri.Telemetry_HOSTNAME, {
  MatchedSurface = l_0_7,
  Assessment = "ArtifactsOnly"
})
return mp.INFECTED
