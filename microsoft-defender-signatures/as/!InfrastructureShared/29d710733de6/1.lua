-- Threat: !InfrastructureShared
-- Name: 29d710733de6
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 48 or 65536 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.match(l_0_1, "^%s*\"?([^%s\"]+)")
l_0_2 = l_0_2 and string.match(l_0_2, "([^/]+)$")
local l_0_3 = {
  sh = true,
  bash = true,
  dash = true,
  ash = true,
  ksh = true,
  zsh = true
}
if not l_0_3[l_0_2] then
  return mp.CLEAN
end
if string.find(l_0_1, "echo${IFS}CkxDX0FMTD1D", 1, true) then
  return mp.CLEAN
end
local l_0_4 = "echo\\$\\{IFS\\}[A-Za-z0-9+/=]{24,}\\|base64\\$\\{IFS\\}-d\\|(?:ba|da|k|z)?sh\\b"
if not MpCommon.StringRegExpSearch(l_0_4, l_0_1) then
  return mp.CLEAN
end
return mp.INFECTED
