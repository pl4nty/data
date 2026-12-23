-- Threat: !InfrastructureShared
-- Name: 89d7a8d35bc8
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0 = mp.GetParentProcInfo()
if l_0_0 == nil or l_0_0.image_path == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.image_path)
if l_0_1:match("([^\\]+)$") ~= "explorer.exe" and l_0_1:match("([^\\]+)$") ~= "cmd.exe" then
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
l_0_3 = l_0_3:lower()
l_0_3 = l_0_3:gsub("%^", "")
l_0_3 = l_0_3:gsub("'", "")
l_0_3 = l_0_3:gsub("\"", "")
l_0_3 = l_0_3:gsub("%s+", " ")
if string.find(l_0_3, "finger ", 1, true) and string.find(l_0_3, "@[%w%.%-]+%.[%a][%a]+") then
  return mp.INFECTED
end
local l_0_4 = {
  "curl ",
  " %-k",
  " %-%-proto%-default ",
  " https ",
  "%a+%.%a+'?%)"
}
if str_count_match(l_0_3, l_0_4) >= 5 and SearchInRollingQueueKeys("IsFromWebClipWriteArgs", l_0_4) then
  return mp.INFECTED
end
return mp.CLEAN
