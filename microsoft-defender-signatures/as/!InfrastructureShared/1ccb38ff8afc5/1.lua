-- Threat: !InfrastructureShared
-- Name: 1ccb38ff8afc5
-- Type: 21
-- Includes: BMLuaLib

local l_0_0 = this_sigattrlog[11]
local l_0_1 = l_0_0.matched and l_0_0.utf8p2 or nil
if l_0_1 == nil or l_0_1 == "" then
  return mp.CLEAN
end
local l_0_2 = l_0_0.ppid
if l_0_2 == nil or l_0_2 == "" then
  return mp.CLEAN
end
local l_0_3 = "KnownRansomwareActivityLinux:Shared"
if not ValidateUniqueRQThresholdForProcess(l_0_3, 1000, 15, l_0_2, l_0_1, 4) then
  return mp.CLEAN
end
return mp.INFECTED
