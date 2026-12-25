-- Threat: !InfrastructureShared
-- Name: !#ALF:Backdoor:Script/WebSeedPageDrop.A
-- Type: 13
-- Includes: WebContainment, LuaFuncHelper, ResearchData
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint & CommonShellExt

local l_0_0 = GetCurrentPPID()
if not l_0_0 then
  return mp.CLEAN
end
local l_0_1 = MpCommon.GetImagePathFromPid(l_0_0)
if not l_0_1 or l_0_1:lower():match("([^\\]+)$") ~= "w3wp.exe" then
  local l_0_2 = mp.GetParentProcInfo(l_0_0)
  if not (l_0_2 and l_0_2.ppid and l_0_2.image_path) or l_0_2.image_path:lower():match("([^\\]+)$") ~= "w3wp.exe" then
    return mp.CLEAN
  end
  l_0_0 = l_0_2.ppid
end
local l_0_3 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FULL, mp.FILEPATH_QUERY_LOWERCASE))
if not l_0_3 then
  return mp.CLEAN
end
local l_0_4, l_0_5, l_0_6 = Infrastructure_MatchWebSeedPageDrop(l_0_3, l_0_0)
if l_0_6 then
  return mp.CLEAN
end
if not l_0_4 then
  return mp.CLEAN
end
l_0_5.Mode = "AsyncLowfi"
local l_0_7 = safeJsonSerialize(l_0_5, 200)
if type(l_0_7) ~= "string" or l_0_7 == "" then
  return mp.CLEAN
end
set_research_data("Evidence", MpCommon.Base64Encode(l_0_7), false)
return mp.INFECTED
