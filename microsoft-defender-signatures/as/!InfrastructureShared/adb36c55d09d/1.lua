-- Threat: !InfrastructureShared
-- Name: adb36c55d09d
-- Type: 21
-- Includes: BMLuaLib, LuaFuncHelper, AppomalyHelpers, WebContainment

local l_0_0 = bm.get_current_process_startup_info()
if not (l_0_0 and l_0_0.ppid) or not GetAppomalyProcessAttribute(l_0_0.ppid) then
  return mp.CLEAN
end
local l_0_1 = true
if GetRollingQueueCountForKey("PFApp_Parent_FileDropped", l_0_0.ppid) == 0 then
  l_0_1 = false
end
local l_0_2 = GetRollingQueueKeyValues("PFApp_Parent_FileDropped", l_0_0.ppid)
local l_0_3 = {}
local l_0_4 = {}
local l_0_5 = 0
for l_0_6, l_0_7 in ipairs(l_0_2) do
  if not l_0_3[l_0_7.value] and l_0_5 < 20 then
    l_0_3[l_0_7.value] = true
    l_0_4[#l_0_4 + 1] = l_0_7.value
    bm.add_related_file(l_0_7.value)
    l_0_5 = l_0_5 + 1
  end
end
bm.add_related_string("Shellcode", safeJsonSerialize(l_0_3), bm.RelatedStringBMReport)
reportSessionInformation()
add_parents()
reportRelevantUntrustedEntities(0)
local l_0_8
if this_sigattrlog[1].matched then
  bm.add_related_string("DetectorID", "LolBinsWin", bm.RelatedStringBMReport)
  l_0_8 = "LolBinsWin"
elseif this_sigattrlog[2].matched then
  bm.add_related_string("DetectorID", "ExploratoryCommands", bm.RelatedStringBMReport)
  l_0_8 = "ExploratoryCommands"
elseif this_sigattrlog[3].matched then
  bm.add_related_string("DetectorID", "InterestingPSCommands", bm.RelatedStringBMReport)
  l_0_8 = "InterestingPSCommands"
elseif this_sigattrlog[4].matched then
  bm.add_related_string("DetectorID", "InterestingCmdArgs", bm.RelatedStringBMReport)
  l_0_8 = "InterestingCmdArgs"
end
local l_0_9 = GetRollingQueueKeyValues("PFApp_Pid_" .. l_0_8, l_0_0.ppid)
local l_0_10 = {}
local l_0_11 = 0
for l_0_12, l_0_13 in ipairs(l_0_9) do
  if not l_0_10[l_0_13.value] and l_0_11 < 20 then
    l_0_10[l_0_13.value] = true
    l_0_11 = l_0_11 + 1
  end
end
if not l_0_1 then
  bm.trigger_sig("ExploratoryCmd_TrackedApps", safeJsonSerialize(l_0_10))
  return mp.CLEAN
end
bm.add_related_string("Exploratory_Commands", safeJsonSerialize(l_0_10), bm.RelatedStringBMReport)
local l_0_14 = "AnomalousFileDropExploratoryCmd[" .. l_0_0.ppid:match("pid:(%d+)") .. "]"
local l_0_15 = {}
l_0_15.DetectorID = l_0_8
l_0_15.InterestingCommands = l_0_10
l_0_15.WebFileEvents = Infrastructure_GetWebDropEvidence(l_0_0.ppid, l_0_4)
IncreaseProcessAnomalyScore(l_0_0.ppid, 5, l_0_14, "PFApp_Parent", l_0_15)
ReportAppomalyAIContext(5)
Infrastructure_ReportWebContainmentDirectoryContext(l_0_4, 5)
return mp.INFECTED
