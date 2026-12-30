-- Threat: !InfrastructureShared
-- Name: !#ALF:Backdoor:Script/ServerContainmentWebDrop.A
-- Type: 13
-- Includes: WebContainment, LuaFuncHelper, ResearchData
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint & CommonShellExt

local l_0_0 = GetCurrentPPID()
if not l_0_0 then
  return mp.CLEAN
end
local l_0_1 = MpCommon.GetImagePathFromPid(l_0_0)
if not Infrastructure_FindWebServerAncestor(l_0_1, l_0_0, 2) then
  return mp.CLEAN
end
local l_0_2 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FULL, mp.FILEPATH_QUERY_LOWERCASE))
if not l_0_2 then
  return mp.CLEAN
end
local l_0_3, l_0_4 = Infrastructure_MatchServerContainmentWebDrop(l_0_2, l_0_0, 10800)
if not l_0_3 then
  return mp.CLEAN
end
l_0_4.Mode = "AsyncLowfi"
local l_0_5 = safeJsonSerialize(l_0_4, 200)
if type(l_0_5) ~= "string" or l_0_5 == "" then
  return mp.CLEAN
end
set_research_data("Evidence", MpCommon.Base64Encode(l_0_5), false)
local l_0_6 = mp.get_contextdata(mp.CONTEXT_DATA_PROCESS_PPID)
if l_0_6 then
  MpCommon.BmTriggerSig(l_0_6, "ServerContainmentWebDropRD", l_0_5)
end
return mp.INFECTED
