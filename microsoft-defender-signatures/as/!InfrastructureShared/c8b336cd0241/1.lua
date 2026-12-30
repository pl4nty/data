-- Threat: !InfrastructureShared
-- Name: c8b336cd0241
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = bm.get_current_process_startup_info()
if type(l_0_0) ~= "table" then
  return mp.CLEAN
end
local l_0_1 = l_0_0.ppid
local l_0_2 = 1
local l_0_3, l_0_4
while l_0_2 <= 2 and type(l_0_1) == "string" and l_0_1 ~= "" do
  local l_0_5, l_0_6 = pcall(mp.GetParentProcInfo, l_0_1)
  if not l_0_5 or type(l_0_6) ~= "table" or type(l_0_6.image_path) ~= "string" then
    break
  end
  local l_0_7 = string.lower(l_0_6.image_path)
  if string.find(l_0_7, "\\users\\public\\", 1, true) and not string.find(l_0_7, "\\users\\public\\desktop\\", 1, true) and string.sub(l_0_7, -4) == ".exe" then
    l_0_3, l_0_4 = l_0_6.image_path, l_0_6.ppid
    break
  end
  l_0_1 = l_0_6.ppid
  l_0_2 = l_0_2 + 1
end
if l_0_3 == nil or type(l_0_4) ~= "string" or l_0_4 == "" then
  return mp.CLEAN
end
local l_0_8 = "IISNemesLoaderRetry_" .. l_0_4
local l_0_9, l_0_10 = pcall(MpCommon.AtomicCounterAdd, l_0_8, 1)
if not l_0_9 or type(l_0_10) ~= "number" then
  pcall(MpCommon.AtomicCounterSet, l_0_8, 1, 60)
  return mp.CLEAN
end
if l_0_10 ~= 4 then
  return mp.CLEAN
end
bm.add_related_file(l_0_3)
bm.add_related_string("IISNemesRetryLoader", string.match(string.lower(l_0_3), "([^\\]+)$") or "?", bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1562.001", "IISNemesLoaderRetry")
return mp.INFECTED
