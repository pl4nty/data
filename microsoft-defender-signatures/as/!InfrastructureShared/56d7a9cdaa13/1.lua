-- Threat: !InfrastructureShared
-- Name: 56d7a9cdaa13
-- Type: 21
-- Includes: BMLuaLib

local l_0_0 = mp.GetScannedPPID()
if l_0_0 == nil or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if l_0_1 == nil or l_0_1 == "" then
  return mp.CLEAN
end
l_0_1 = string.lower(l_0_1)
l_0_1 = l_0_1:gsub("%^", "")
l_0_1 = l_0_1:gsub("'", "")
l_0_1 = l_0_1:gsub(",", "")
l_0_1 = l_0_1:gsub("%s+", " ")
local l_0_2 = {
  "connectionstring",
  "machinekey",
  "appsettings",
  "<add key",
  "password",
  "pwd",
  "secret",
  "aes",
  "data source",
  "user id",
  "initial catalog",
  "provider"
}
if not contains(l_0_1, l_0_2) then
  return mp.CLEAN
end
return mp.INFECTED
