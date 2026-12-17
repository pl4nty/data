-- Threat: !InfrastructureShared
-- Name: 169d71c7ed11e
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 30 or 2048 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if not string.find(l_0_2, "/create", 1, true) then
  return mp.CLEAN
end
local l_0_3 = string.match(l_0_2, "/ru%s+\"([^\"]+)\"") or string.match(l_0_2, "/ru%s+(%S+)")
if l_0_3 ~= "system" and l_0_3 ~= "nt authority\\system" then
  return mp.CLEAN
end
local l_0_4 = string.find(l_0_2, "windefupd", 1, true) or string.find(l_0_2, "hourlyupdate", 1, true) or string.find(l_0_2, "ngen_v3.5", 1, true) or string.find(l_0_2, "ngen v3.5.30729.5420", 1, true) or string.find(l_0_2, "microsoftedgeupdatetaskmachinecore", 1, true)
if not l_0_4 then
  return mp.CLEAN
end
local l_0_5, l_0_6 = pcall(MpCommon.CommandLineToArgv, l_0_1)
if not l_0_5 or type(l_0_6) ~= "table" or 128 < #l_0_6 then
  return mp.CLEAN
end
local l_0_7
for l_0_8, l_0_9 in ipairs(l_0_6) do
  if type(l_0_9) ~= "string" then
    return mp.CLEAN
  end
  if string.lower(l_0_9) == "/tr" then
    if l_0_7 ~= nil then
      return mp.CLEAN
    end
    l_0_7 = l_0_6[l_0_8 + 1]
  end
end
if type(l_0_7) ~= "string" then
  return mp.CLEAN
end
local l_0_10, l_0_11 = pcall(MpCommon.CommandLineToArgv, l_0_7)
if not l_0_10 or type(l_0_11) ~= "table" or type(l_0_11[1]) ~= "string" then
  return mp.CLEAN
end
local l_0_12 = string.lower(l_0_11[1])
if not string.match(l_0_12, "%.exe$") then
  return mp.CLEAN
end
if not string.find(l_0_12, "\\users\\public\\", 1, true) and not string.find(l_0_12, "%public%", 1, true) then
  return mp.CLEAN
end
return mp.INFECTED
