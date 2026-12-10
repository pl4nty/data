-- Threat: !InfrastructureShared
-- Name: 19d7bf7e4134
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 24 or 65536 < #l_0_1 then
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
local l_0_4 = "(?:^|[\\s'\"])-c\\s+['\"]?\\s*echo\\s+N[0-9]{6,8}(?:\\s*[;\\r\\n&]|\\s+\\S)"
if not MpCommon.StringRegExpSearch(l_0_4, l_0_1) then
  return mp.CLEAN
end
local l_0_5 = string.match(l_0_1, "echo%s+N%d%d%d%d%d%d%d?%d?(.*)$")
if l_0_5 == nil or not string.find(l_0_5, "[%a/%$]") then
  return mp.CLEAN
end
return mp.INFECTED
