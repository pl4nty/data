-- Threat: !InfrastructureShared
-- Name: 32b3c4122dc2
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = bm.get_current_process_startup_info()
if type(l_0_0) ~= "table" or l_0_0.ppid == nil then
  return mp.CLEAN
end
local l_0_1, l_0_2 = pcall(mp.GetParentProcInfo, l_0_0.ppid)
if not l_0_1 or type(l_0_2) ~= "table" or type(l_0_2.image_path) ~= "string" then
  return mp.CLEAN
end
local l_0_3 = string.lower(l_0_2.image_path)
if not string.find(l_0_3, "\\users\\public\\", 1, true) and not string.find(l_0_3, "\\windows\\temp\\", 1, true) and not string.match(l_0_3, "\\users\\[^\\]+\\music\\") and not string.find(l_0_3, "\\programdata\\", 1, true) then
  return mp.CLEAN
end
if string.match(l_0_3, "^%a:\\users\\public\\") or string.match(l_0_3, "^%a:\\windows\\temp\\") then
  bm.add_related_file(l_0_2.image_path)
end
bm.add_related_string("IISNemesUacBypassParent", string.match(l_0_3, "([^\\]+)$") or "?", bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1548.002", "IISNemesFodhelper")
return mp.INFECTED
