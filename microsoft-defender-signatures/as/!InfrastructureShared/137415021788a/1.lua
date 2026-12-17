-- Threat: !InfrastructureShared
-- Name: 137415021788a
-- Type: 21
-- Includes: BMLuaLib

local l_0_0 = string.lower(nri.GetURI())
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = {
  "%e2%80%9c",
  "%e2%80%9d",
  "%e2%80%a8",
  "%u201c",
  "%u201d",
  "%u2028"
}
local l_0_2 = {
  "/.../",
  "..?\\",
  "\\..\\"
}

local function l_0_3(l_1_0)
  if l_1_0 == nil or l_1_0 == "" then
    return false
  end
  local l_1_1 = string.lower(l_1_0)
  if not contains(l_1_1, l_0_1, true) then
    return false
  end
  if not contains(l_1_1, l_0_2, true) then
    return false
  end
  return true
end

local l_0_4 = l_0_3(l_0_0)
if not l_0_4 then
  return mp.CLEAN
end
local l_0_5 = l_0_4
if l_0_4 then
  l_0_5 = "request"
end
nri.AddTelemetry(nri.Telemetry_HOSTNAME, {
  MatchedSurface = l_0_5,
  Assessment = "ArtifactsOnly"
})
return mp.INFECTED
