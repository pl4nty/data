-- Threat: !InfrastructureShared
-- Name: 4941adec5398
-- Type: 21

local l_0_0 = nri.GetURI()
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0):gsub("^%a[%w+%.%-]*://[^/?#]*", "")
if not string.match(l_0_1, "^/tasks/%d+/i%d%d+/") then
  return mp.CLEAN
end
nri.AddTelemetry(mp.bitor(nri.Telemetry_HOSTNAME, nri.Telemetry_PATH), {
  stage = "artex-task-stage-download"
})
return mp.INFECTED
