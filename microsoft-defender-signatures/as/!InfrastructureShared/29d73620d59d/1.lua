-- Threat: !InfrastructureShared
-- Name: 29d73620d59d
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 40 or 65536 < #l_0_1 then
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
local l_0_4 = "LS0tLS1CRUdJTi(?:BSU0EgUFJJVkFURSBLRVkt|BPUEVOU1NIIFBSSVZBVEUgS0VZLS0tLS0|BFQyBQUklWQVRFIEtFWS0t|BEU0EgUFJJVkFURSBLRVkt|BQUklWQVRFIEtFWS0t|BFTkNSWVBURUQgUFJJVkFURSBLRVkt)"
if not MpCommon.StringRegExpSearch(l_0_4, l_0_1) then
  return mp.CLEAN
end
local l_0_5 = "base64(?:\\s+|\\$\\{IFS\\}|,)(?:-d|--decode)"
if not MpCommon.StringRegExpSearch(l_0_5, l_0_1) then
  return mp.CLEAN
end
if not string.find(l_0_1, ">", 1, true) and not string.find(l_0_1, "tee", 1, true) then
  return mp.CLEAN
end
return mp.INFECTED
