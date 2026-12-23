-- Threat: !InfrastructureShared
-- Name: !#ALF:Backdoor:Script/ServerContainmentWebDrop.A
-- Type: 13
-- Includes: WebContainment, LuaFuncHelper, ResearchData
-- MpAttributes: RPF:TopLevelFile & MpNewlyCreatedHint

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FULL, mp.FILEPATH_QUERY_LOWERCASE))
if not l_0_0 then
  return mp.CLEAN
end
local l_0_1 = GetCurrentPPID()
if not l_0_1 then
  return mp.CLEAN
end
local l_0_2, l_0_3 = Infrastructure_MatchServerContainmentWebDrop(l_0_0, l_0_1, 10800)
if not l_0_2 then
  return mp.CLEAN
end
l_0_3.Mode = "AsyncLowfi"
local l_0_4 = safeJsonSerialize(l_0_3, 200)
if type(l_0_4) ~= "string" or l_0_4 == "" then
  return mp.CLEAN
end
set_research_data("Evidence", MpCommon.Base64Encode(l_0_4), false)
return mp.INFECTED
