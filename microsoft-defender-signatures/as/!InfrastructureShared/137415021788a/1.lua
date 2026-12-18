-- Threat: !InfrastructureShared
-- Name: 137415021788a
-- Type: 21
-- Includes: BMLuaLib

if nri.IsResponse() then
  return mp.CLEAN
end
local l_0_0 = nri.GetURI()
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0)
local l_0_2 = {
  "%e2%80%9c",
  "%e2%80%9d",
  "%e2%80%a8",
  "%u201c",
  "%u201d",
  "%u2028"
}
if not contains(l_0_1, l_0_2, true) then
  return mp.CLEAN
end
local l_0_3 = {
  "/.../",
  "..?\\",
  "\\..\\"
}
if not contains(l_0_1, l_0_3, true) then
  return mp.CLEAN
end
nri.AddTelemetry(nri.Telemetry_HOSTNAME, {
  MatchedSurface = "URI",
  Assessment = "UriArtifactsOnly",
  UriBytes = tostring(#l_0_0)
})
return mp.INFECTED
