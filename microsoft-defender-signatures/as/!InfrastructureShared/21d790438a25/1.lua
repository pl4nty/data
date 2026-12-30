-- Threat: !InfrastructureShared
-- Name: 21d790438a25
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = versioning.GetOrgID()
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
l_0_0 = string.lower(l_0_0)
if l_0_0 ~= "9ee8ddb9-e98f-4b86-a160-fe3b96f39cc6" and versioning.IsSampled(100000, false, true, true) == false then
  return mp.CLEAN
end
local l_0_1 = mp.GetScannedPPID()
if type(l_0_1) ~= "string" or l_0_1 == "" then
  return mp.CLEAN
end
local l_0_2 = string.lower(mp.GetProcessCommandLine(l_0_1) or "")
local l_0_3 = string.match(l_0_2, "^%s*\"([^\"]+)\"") or string.match(l_0_2, "^%s*(%S+)") or ""
local l_0_4 = string.match(l_0_3, "([^\\/]+)$") or l_0_3
local l_0_5 = {
  ["net.exe"] = true,
  ["net1.exe"] = true,
  net = true,
  net1 = true,
  ["cmd.exe"] = true,
  cmd = true,
  ["powershell.exe"] = true,
  powershell = true,
  ["pwsh.exe"] = true
}
if not l_0_5[l_0_4] then
  return mp.CLEAN
end
if l_0_4 == "cmd" or l_0_4 == "cmd.exe" then
  local l_0_6 = string.match(l_0_2, "^%s*\"[^\"]+\"%s+(.+)$") or string.match(l_0_2, "^%s*%S+%s+(.+)$")
  if l_0_6 and string.match(l_0_6, "^/c%s+echo%s+net%s+share:%s*>>%s*[a-z0-9_%.:\\%-]+%s*$") then
    return mp.CLEAN
  end
end
if not IsProcNameInParentProcessTree("CMDHSTR", {
  "picus.simulator.exe",
  "picus.agent.exe",
  "picus.simulation.agentservice.exe"
}, 5) then
  return mp.CLEAN
end
return mp.INFECTED
