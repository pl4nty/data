-- Threat: !InfrastructureShared
-- Name: c8b308c07e7d
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = bm.get_current_process_startup_info()
if type(l_0_0) ~= "table" or type(l_0_0.command_line) ~= "string" or #l_0_0.command_line > 4096 then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.command_line)
if not string.find(l_0_1, "-exclusionpath", 1, true) and not string.find(l_0_1, "-exclusionprocess", 1, true) and not string.find(l_0_1, "-exclusionextension", 1, true) then
  return mp.CLEAN
end
local l_0_2 = l_0_0.ppid
local l_0_3 = 1
local l_0_4
while l_0_3 <= 2 and l_0_2 ~= nil and l_0_4 == nil do
  local l_0_5, l_0_6 = pcall(mp.GetParentProcInfo, l_0_2)
  if not l_0_5 or type(l_0_6) ~= "table" or type(l_0_6.image_path) ~= "string" then
    l_0_2 = nil
  else
    local l_0_7 = string.lower(l_0_6.image_path)
    if string.find(l_0_7, "\\users\\public\\desktop\\", 1, true) then
      l_0_4 = string.match(l_0_7, "([^\\]+)$") or "?"
    elseif string.find(l_0_7, "\\users\\public\\", 1, true) then
      return mp.CLEAN
    else
      l_0_2 = l_0_6.ppid
    end
  end
  l_0_3 = l_0_3 + 1
end
if l_0_4 == nil then
  return mp.CLEAN
end
bm.add_related_string("IISNemesDesktopExclusionTool", l_0_4, bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1562.001", "IISNemesDefenderExclusionDesktop")
return mp.INFECTED
