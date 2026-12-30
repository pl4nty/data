-- Threat: !InfrastructureShared
-- Name: 75d7a48dc9f9
-- Type: 21
-- Includes: LuaFuncHelper

local l_0_0 = mp.GetParentProcInfo()
if l_0_0 == nil or l_0_0.image_path == nil then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.image_path)
if not string.find(l_0_1, "\\windows\\explorer.exe", 1, true) then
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
local l_0_4 = {
  "msiexec.exe",
  "http",
  "%.cfd[\\/]%w+",
  "%.sbs[\\/]%w+",
  "%.vercel%.app[\\/]%w+%.msi"
}
if str_count_match(l_0_3, l_0_4) >= 3 and SearchInRollingQueueKeys("IsFromWebClipWrite", l_0_4, false, 3) then
  return mp.INFECTED
end
return mp.CLEAN
