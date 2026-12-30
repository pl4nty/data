-- Threat: !InfrastructureShared
-- Name: 9fb3f8bf4aae
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = bm.get_current_process_startup_info()
if type(l_0_0) ~= "table" or type(l_0_0.command_line) ~= "string" or #l_0_0.command_line > 4096 then
  return mp.CLEAN
end
local l_0_1 = string.lower(l_0_0.command_line)
if not string.find(l_0_1, "add-mppreference", 1, true) then
  return mp.CLEAN
end
if not string.find(l_0_1, "-exclusionpath", 1, true) and not string.find(l_0_1, "-exclusionprocess", 1, true) and not string.find(l_0_1, "-exclusionextension", 1, true) then
  return mp.CLEAN
end
if string.find(l_0_1, "\\dropbox\\exch-serv\\", 1, true) then
  return mp.CLEAN
end

local function l_0_2(l_1_0)
  return string.match(l_1_0, "\\users\\[^\\]+\\music\\") ~= nil
end

local l_0_3 = l_0_0.ppid
local l_0_4
local l_0_5 = 1
while l_0_5 <= 4 and l_0_3 ~= nil and l_0_4 == nil do
  local l_0_6, l_0_7 = pcall(mp.GetParentProcInfo, l_0_3)
  if not l_0_6 or type(l_0_7) ~= "table" or type(l_0_7.image_path) ~= "string" then
    l_0_3 = nil
  else
    local l_0_8 = string.lower(l_0_7.image_path)
    if string.sub(l_0_8, -12) == "\\ccmexec.exe" or string.find(l_0_8, "\\microsoft intune management extension\\", 1, true) then
      return mp.CLEAN
    end
    if string.sub(l_0_8, -17) == "\\inetsrv\\w3wp.exe" then
      l_0_4 = "iis"
    elseif l_0_5 <= 2 and (not (not string.find(l_0_8, "\\users\\public\\", 1, true) or string.find(l_0_8, "\\users\\public\\desktop\\", 1, true)) or l_0_2(l_0_8) and not string.find(l_0_8, "\\music\\mirae labs launcher\\", 1, true)) then
      l_0_4 = "dropfolder"
    else
      l_0_3 = l_0_7.ppid
    end
  end
  l_0_5 = l_0_5 + 1
end
if l_0_4 == nil then
  return mp.CLEAN
end
bm.add_related_string("IISNemesEvasionLineage", l_0_4, bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1562.001", "IISNemesDefenderExclusion")
return mp.INFECTED
