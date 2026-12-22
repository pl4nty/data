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
local l_0_5 = string.match(l_0_2, "& del%s+(.+)$")
if l_0_5 == nil then
  return mp.CLEAN
end
for l_0_6 = 1, 4 do
  l_0_5 = string.gsub(l_0_5, "^/%a%s+", "")
end
l_0_5 = string.match(l_0_5, "^\"([^\"]+)\"") or string.match(l_0_5, "^(%S+)")
if l_0_5 == nil or not string.match(l_0_5, "%.exe$") then
  return mp.CLEAN
end
if string.find(l_0_5, "\\appdata\\", 1, true) then
  return mp.CLEAN
end
if not string.match(l_0_5, "^%a:\\users\\public\\[^\\]+%.exe$") and not string.match(l_0_5, "^%a:\\users\\public\\[^\\]+\\[^\\]+%.exe$") and not string.find(l_0_5, "\\windows\\temp\\microsoft.net\\", 1, true) then
  return mp.CLEAN
end
return mp.INFECTED
