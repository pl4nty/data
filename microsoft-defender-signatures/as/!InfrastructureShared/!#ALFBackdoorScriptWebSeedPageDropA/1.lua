-- Threat: !InfrastructureShared
-- Name: !#ALF:Backdoor:Script/WebSeedPageDrop.A
-- Type: 13
-- Includes: WebContainment, LuaFuncHelper, ResearchData
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint & CommonShellExt

local l_0_0 = GetCurrentPPID()
if not l_0_0 then
  return mp.CLEAN
end
local l_0_1 = l_0_0
local l_0_2 = MpCommon.GetImagePathFromPid(l_0_0)
if not l_0_2 or l_0_2:lower():match("([^\\]+)$") ~= "w3wp.exe" then
  local l_0_3 = mp.GetParentProcInfo(l_0_0)
  if not (l_0_3 and l_0_3.ppid and l_0_3.image_path) or l_0_3.image_path:lower():match("([^\\]+)$") ~= "w3wp.exe" then
    return mp.CLEAN
  end
  l_0_0 = l_0_3.ppid
end
local l_0_4 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FULL, mp.FILEPATH_QUERY_LOWERCASE))
if not l_0_4 then
  return mp.CLEAN
end
local l_0_5, l_0_6, l_0_7 = Infrastructure_MatchWebSeedPageDrop(l_0_4, l_0_0)
local l_0_8 = "PageDrop"
if not l_0_5 and not l_0_7 then
  l_0_5, l_0_6, l_0_7 = Infrastructure_MatchWebSeedDropExec(l_0_4, l_0_1, l_0_0)
  l_0_8 = "DropExec"
end
if l_0_7 then
  return mp.CLEAN
end
if not l_0_5 then
  return mp.CLEAN
end
l_0_6.Mode = "AsyncLowfi"
local l_0_9 = safeJsonSerialize(l_0_6, 200)
if type(l_0_9) ~= "string" or l_0_9 == "" then
  return mp.CLEAN
end
set_research_data("DetectionType", l_0_8, false)
set_research_data("Evidence", MpCommon.Base64Encode(l_0_9), false)
local l_0_10 = mp.get_contextdata(mp.CONTEXT_DATA_PROCESS_PPID)
if l_0_10 then
  MpCommon.BmTriggerSig(l_0_10, "ServerContainmentWebDropRD", l_0_9)
end
return mp.INFECTED
