-- Threat: !InfrastructureShared
-- Name: a3d79f2d5fbc
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 20 or 1024 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
local l_0_3 = string.find(l_0_2, "ping", 1, true)
local l_0_4 = string.find(l_0_2, "& del ", 1, true)
if l_0_3 == nil or l_0_4 == nil or l_0_3 > l_0_4 then
  return mp.CLEAN
end
if not string.find(l_0_2, "127.0.0.1", 1, true) then
  return mp.CLEAN
end
return mp.INFECTED
