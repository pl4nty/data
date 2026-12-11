-- Threat: !InfrastructureShared
-- Name: 47d729996dd5
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or l_0_1 == "" or 32768 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = MpCommon.CommandLineToArgv(l_0_1)
if type(l_0_2) ~= "table" or type(l_0_2[1]) ~= "string" then
  return mp.CLEAN
end
local l_0_3 = false
for l_0_4, l_0_5 in ipairs(l_0_2) do
  if type(l_0_5) == "string" and not string.find(l_0_5, "://", 1, true) then
    local l_0_6
    if string.sub(l_0_5, 1, 1) == "/" then
      l_0_6 = string.match(l_0_5, "([^/]+)$")
    else
      l_0_6 = string.match(l_0_5, "([^\\/]+)$")
    end
    if l_0_6 ~= nil then
      l_0_6 = string.lower(l_0_6)
      if string.sub(l_0_6, 1, 4) == "artx" or string.sub(l_0_6, 1, 5) == "artix" or string.sub(l_0_6, 1, 5) == "artex" then
        l_0_3 = true
      end
    end
  end
end
if not l_0_3 then
  return mp.CLEAN
end
return mp.INFECTED
