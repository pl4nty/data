-- Threat: !InfrastructureShared
-- Name: 342b3d19b6f4a
-- Type: 21
-- Includes: WebContainment, LuaFuncHelper, AppomalyHelpers

local l_0_0
for l_0_1, l_0_2 in ipairs({
  this_sigattrlog[10] or false,
  this_sigattrlog[11] or false,
  this_sigattrlog[12] or false,
  this_sigattrlog[13] or false,
  this_sigattrlog[14] or false,
  this_sigattrlog[15] or false
}) do
  if l_0_2 and l_0_2.matched and l_0_2.utf8p1 and (not l_0_0 or l_0_2.timestamp > l_0_0.timestamp) then
    l_0_0 = l_0_2
  end
end
if not l_0_0 then
  return mp.CLEAN
end
local l_0_3 = bm.get_current_process_startup_info()
if not l_0_3 or not l_0_3.ppid then
  return mp.CLEAN
end
local l_0_4 = bm.get_imagepath()
if not Infrastructure_IsWebServerProcess(l_0_4, l_0_3.ppid) then
  return mp.CLEAN
end
local l_0_5, l_0_6 = Infrastructure_GetRecentAISeeds()
if not next(l_0_5) then
  return mp.CLEAN
end
local l_0_7, l_0_8 = safeJsonSerialize(l_0_5, 200)
if type(l_0_7) ~= "string" or l_0_7 == "" then
  bm.add_related_string("WebSpawnEvidenceError", l_0_8 or "Failed to serialize seed evidence", bm.RelatedStringBMReport)
  return mp.CLEAN
end
local l_0_9 = false
for l_0_10, l_0_11 in ipairs(l_0_5) do
  if l_0_11.Queue == "AIBlocked" then
    l_0_9 = true
    break
  end
end
if not l_0_9 then
  local l_0_12, l_0_13 = safeJsonSerialize({
    WouldBlockProcess = l_0_0.utf8p1,
    ChildCommandLine = l_0_0.utf8p2,
    Creator = l_0_4,
    CreatorProcessId = l_0_3.ppid,
    ServerAncestor = l_0_4,
    ServerProcessId = l_0_3.ppid,
    SeedEvidence = l_0_7,
    SeedScore = tostring(l_0_6),
    Mode = "TelemetryOnly;WindowDays=3;DirectChild=true;ChildShortlist=true;AnyAISeed=true;Event=BM_ProcessCreate"
  })
  if type(l_0_12) ~= "string" or l_0_12 == "" then
    bm.add_related_string("WebSpawnEvidenceError", l_0_13 or "Failed to serialize lowfi payload", bm.RelatedStringBMReport)
    return mp.CLEAN
  end
  bm.trigger_sig("PostCompromiseWebSpawnLowfi", l_0_12)
  return mp.CLEAN
end
bm.add_related_string("WouldBlockProcess", l_0_0.utf8p1, bm.RelatedStringBMReport)
if l_0_0.utf8p2 then
  bm.add_related_string("ChildCommandLine", l_0_0.utf8p2, bm.RelatedStringBMReport)
end
bm.add_related_string("Creator", l_0_4, bm.RelatedStringBMReport)
bm.add_related_string("CreatorProcessId", l_0_3.ppid, bm.RelatedStringBMReport)
bm.add_related_string("ServerAncestor", l_0_4, bm.RelatedStringBMReport)
bm.add_related_string("ServerProcessId", l_0_3.ppid, bm.RelatedStringBMReport)
bm.add_related_string("SeedEvidence", l_0_7, bm.RelatedStringBMReport)
bm.add_related_string("SeedScore", tostring(l_0_6), bm.RelatedStringBMReport)
bm.add_related_string("Mode", "TelemetryOnly;WindowDays=3;DirectChild=true;ChildShortlist=true;AnyAISeed=true;Event=BM_ProcessCreate", bm.RelatedStringBMReport)
return mp.INFECTED
