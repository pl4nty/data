-- Threat: !InfrastructureShared
-- Name: b5d7e067a6b3
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 20 or 2048 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if not string.find(l_0_2, "curl", 1, true) then
  return mp.CLEAN
end
if not string.find(l_0_2, "ftp://", 1, true) then
  return mp.CLEAN
end
if not string.find(l_0_2, " -u ", 1, true) and not string.find(l_0_2, " --user ", 1, true) then
  return mp.CLEAN
end
if not string.find(l_0_2, "\\users\\public\\", 1, true) and not string.find(l_0_2, "%public%\\", 1, true) then
  return mp.CLEAN
end
local l_0_3, l_0_4 = pcall(MpCommon.CommandLineToArgv, l_0_1)
if not l_0_3 or type(l_0_4) ~= "table" or 128 < #l_0_4 then
  return mp.CLEAN
end
local l_0_5
for l_0_6, l_0_7 in ipairs(l_0_4) do
  if type(l_0_7) ~= "string" then
    return mp.CLEAN
  end
  local l_0_8
  if l_0_7 == "-o" or l_0_7 == "--output" or string.match(l_0_7, "^%-%a+o$") then
    l_0_8 = l_0_4[l_0_6 + 1]
  elseif string.sub(l_0_7, 1, 9) == "--output=" then
    l_0_8 = string.sub(l_0_7, 10)
  elseif string.sub(l_0_7, 1, 2) == "-o" and 2 < #l_0_7 then
    l_0_8 = string.sub(l_0_7, 3)
  end
  if l_0_8 ~= nil then
    if l_0_5 ~= nil then
      return mp.CLEAN
    end
    l_0_5 = l_0_8
  end
end
if type(l_0_5) ~= "string" then
  return mp.CLEAN
end
l_0_5 = string.lower(l_0_5)
if not string.match(l_0_5, "%.exe$") then
  return mp.CLEAN
end
if not string.match(l_0_5, "^%a:\\users\\public\\") and not string.match(l_0_5, "^%%public%%\\") then
  return mp.CLEAN
end
return mp.INFECTED
