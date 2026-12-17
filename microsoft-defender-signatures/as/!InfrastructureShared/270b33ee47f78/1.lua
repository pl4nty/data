-- Threat: !InfrastructureShared
-- Name: 270b33ee47f78
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = bm.get_current_process_startup_info()
if type(l_0_0) ~= "table" or type(l_0_0.ppid) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = type(l_0_0.command_line) == "string" and #l_0_0.command_line < 4096 and string.lower(l_0_0.command_line) or ""
if string.find(l_0_1, "dspmqver", 1, true) or string.find(l_0_1, "--eoim", 1, true) or string.find(l_0_1, "--enable-speech-input", 1, true) or string.find(l_0_1, "cacls", 1, true) then
  return mp.CLEAN
end
local l_0_2, l_0_3 = pcall(mp.GetParentProcInfo, l_0_0.ppid)
if not l_0_2 or type(l_0_3) ~= "table" or type(l_0_3.image_path) ~= "string" or type(l_0_3.ppid) ~= "string" then
  return mp.CLEAN
end
if string.lower(string.sub(l_0_3.image_path, -17)) ~= "\\inetsrv\\w3wp.exe" then
  return mp.CLEAN
end
local l_0_4 = MpCommon.GetCurrentTimeT()
if type(l_0_4) ~= "number" then
  return mp.CLEAN
end
local l_0_5
for l_0_6 = 0, 10 do
  local l_0_7, l_0_8 = pcall(MpCommon.RollingQueueQueryKey, "IISNemesCompile_v2", l_0_3.ppid .. "|" .. tostring(l_0_4 - l_0_6))
  if l_0_7 and type(l_0_8) == "table" then
    l_0_5 = l_0_6
    break
  end
end
if l_0_5 == nil then
  return mp.CLEAN
end
bm.add_related_string("IISNemesCompileToChildSec", tostring(l_0_5), bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1505.003", "IISNemesCompileChild")
return mp.INFECTED
