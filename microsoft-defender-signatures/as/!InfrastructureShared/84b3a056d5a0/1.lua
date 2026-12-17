-- Threat: !InfrastructureShared
-- Name: 84b3a056d5a0
-- Type: 21

local l_0_0 = bm.get_current_process_startup_info()
if type(l_0_0) ~= "table" or type(l_0_0.ppid) ~= "string" then
  return mp.CLEAN
end
local l_0_1, l_0_2 = pcall(mp.GetParentProcInfo, l_0_0.ppid)
if not l_0_1 or type(l_0_2) ~= "table" or type(l_0_2.image_path) ~= "string" or type(l_0_2.ppid) ~= "string" then
  return mp.CLEAN
end
if string.lower(string.sub(l_0_2.image_path, -17)) ~= "\\inetsrv\\w3wp.exe" then
  return mp.CLEAN
end
local l_0_3 = MpCommon.GetCurrentTimeT()
if type(l_0_3) ~= "number" then
  return mp.CLEAN
end
local l_0_4 = "IISNemesCompile_v2"
local l_0_5 = 12
if not pcall(MpCommon.RollingQueueCreate, l_0_4, 256, l_0_5, 1) then
  return mp.CLEAN
end
pcall(MpCommon.RollingQueueAppend, l_0_4, l_0_2.ppid .. "|" .. tostring(l_0_3), tostring(l_0_3), l_0_5)
return mp.CLEAN
