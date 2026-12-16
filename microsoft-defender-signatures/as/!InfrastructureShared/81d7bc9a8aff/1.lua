-- Threat: !InfrastructureShared
-- Name: 81d7bc9a8aff
-- Type: 21
-- Includes: BMLuaLib, LuaFuncHelper

local l_0_0 = mp.GetParentProcInfo()
if l_0_0 == nil or l_0_0.image_path == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.image_path)
if l_0_1:match("([^\\]+)$") ~= "explorer.exe" then
  return mp.CLEAN
end
local l_0_2 = mp.GetScannedPPID()
if l_0_2 == nil then
  return mp.CLEAN
end
local l_0_3 = mp.GetProcessCommandLine(l_0_2)
if l_0_3 == nil then
  return mp.CLEAN
end
l_0_3 = string.lower(l_0_3)
local l_0_4, l_0_5, l_0_6 = pcall(commandline_to_argv, l_0_3)
if not (l_0_4 and type(l_0_5) == "number" and 3 <= l_0_5) or type(l_0_6) ~= "table" or next(l_0_6) == nil then
  return mp.CLEAN
end
local l_0_7 = table.concat(l_0_6, " ", 2)
if IsKeyInRollingQueue("IsFromWebClipWriteArgs", l_0_7, true) then
  return mp.INFECTED
end
return mp.CLEAN
