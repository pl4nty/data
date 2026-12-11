-- Threat: !InfrastructureShared
-- Name: 145d73ca34f79
-- Type: 21

local l_0_0 = mp.GetParentProcInfo()
if type(l_0_0) ~= "table" or type(l_0_0.image_path) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = string.match(string.lower(l_0_0.image_path), "[^\\/]+$")
if l_0_1 ~= "sqlservr.exe" then
  return mp.CLEAN
end
local l_0_2 = mp.GetScannedPPID()
if type(l_0_2) ~= "string" or l_0_2 == "" then
  return mp.CLEAN
end
local l_0_3 = mp.GetProcessCommandLine(l_0_2)
if type(l_0_3) ~= "string" or l_0_3 == "" or 32768 < #l_0_3 then
  return mp.CLEAN
end
local l_0_4 = "cmd.exe\" /c whoami /priv"
if string.sub(string.lower(l_0_3), 1, #l_0_4) == l_0_4 then
  return mp.CLEAN
end
return mp.INFECTED
