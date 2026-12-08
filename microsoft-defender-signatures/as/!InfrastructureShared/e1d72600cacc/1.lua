-- Threat: !InfrastructureShared
-- Name: e1d72600cacc
-- Type: 21
-- Includes: BMLuaLib

local l_0_0 = mp.GetScannedPPID()
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if l_0_1 == nil then
  return mp.CLEAN
end
local l_0_2
for l_0_3 in l_0_1:gmatch(" [%w._%+%-]+@([A-Za-z0-9][A-Za-z0-9.]*%.[A-Za-z][A-Za-z]+)%f[%s%z@]") do
  local l_0_4, l_0_5 = l_0_3:gsub("%.", "")
  if l_0_5 <= 3 and not l_0_3:find("..", 1, true) then
    l_0_2 = l_0_3
  end
end
if l_0_2 == nil then
  return mp.CLEAN
end
l_0_2 = "http://" .. l_0_2
local l_0_6 = {}
l_0_6.SIG_CONTEXT = "CMD"
l_0_6.CONTENT_SOURCE = "FINGER_CMDLINE"
l_0_6.PROCESS_CONTEXT = "finger.exe"
l_0_6.FILELESS = "true"
l_0_6.CMDLINE_URL = "true"
local l_0_7, l_0_8 = ExtractUrlGetReputation(l_0_2, l_0_6, true, 2, 60, false, 3000)
if l_0_7 then
  return mp.INFECTED
end
return mp.CLEAN
