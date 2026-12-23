-- Threat: !InfrastructureShared
-- Name: 69d74a3d88e1
-- Type: 21
-- Includes: WebContainment, LuaFuncHelper, ResearchData

local l_0_0 = mp.GetScannedPPID()
if not l_0_0 then
  return mp.CLEAN
end
local l_0_1 = MpCommon.GetImagePathFromPid(l_0_0)
if type(l_0_1) ~= "string" then
  return mp.CLEAN
end
local l_0_2 = l_0_1:lower():match("([^\\]+)$")
if l_0_2 ~= "cmd.exe" and l_0_2 ~= "powershell.exe" and l_0_2 ~= "pwsh.exe" and l_0_2 ~= "mshta.exe" and l_0_2 ~= "wscript.exe" and l_0_2 ~= "cscript.exe" then
  return mp.CLEAN
end
local l_0_3 = mp.GetParentProcInfo(l_0_0)
local l_0_4, l_0_5 = Infrastructure_GetServerContainmentProcessSeeds(l_0_0, 10800, true)
if not next(l_0_4) then
  return mp.CLEAN
end
local l_0_6 = safeJsonSerialize({
  Mode = "TelemetryOnly",
  WindowSeconds = 10800,
  Scope = "ProcessOrAncestor",
  WouldBlockProcess = l_0_1,
  ChildProcessId = l_0_0,
  ChildCommandLine = mp.GetProcessCommandLine(l_0_0),
  Creator = l_0_3 and l_0_3.image_path,
  CreatorProcessId = l_0_3 and l_0_3.ppid,
  SeedEvidence = l_0_4,
  SeedScore = l_0_5
}, 200)
if type(l_0_6) ~= "string" or l_0_6 == "" then
  return mp.CLEAN
end
set_research_data("Evidence", MpCommon.Base64Encode(l_0_6), false)
return mp.INFECTED
