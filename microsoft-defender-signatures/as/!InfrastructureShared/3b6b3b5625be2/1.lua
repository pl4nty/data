-- Threat: !InfrastructureShared
-- Name: 3b6b3b5625be2
-- Type: 21
-- Includes: WebContainment, LuaFuncHelper

local l_0_0
for l_0_1, l_0_2 in ipairs({
  this_sigattrlog[10] or false,
  this_sigattrlog[11] or false,
  this_sigattrlog[12] or false,
  this_sigattrlog[13] or false,
  this_sigattrlog[14] or false,
  this_sigattrlog[15] or false,
  this_sigattrlog[16] or false,
  this_sigattrlog[17] or false,
  this_sigattrlog[18] or false,
  this_sigattrlog[19] or false
}) do
  if l_0_2 and l_0_2.matched and l_0_2.utf8p1 and (not l_0_0 or l_0_2.timestamp > l_0_0.timestamp) then
    l_0_0 = l_0_2
  end
end
local l_0_3 = l_0_0 and l_0_0.utf8p1
if not l_0_3 then
  return mp.CLEAN
end
local l_0_4 = string.lower(l_0_3):match("%.([%w]+)$")
local l_0_5 = {
  asp = true,
  aspx = true,
  ashx = true,
  asmx = true,
  axd = true,
  cshtml = true,
  vbhtml = true,
  jsp = true,
  jspx = true,
  jspf = true,
  php = true,
  php3 = true,
  php4 = true,
  php5 = true,
  php7 = true,
  php8 = true,
  phtml = true
}
if not l_0_5[l_0_4] then
  return mp.CLEAN
end
local l_0_6, l_0_7, l_0_8 = Infrastructure_GetWebContainmentSeeds(l_0_3)
if not next(l_0_6) then
  return mp.CLEAN
end
local l_0_9 = bm.get_current_process_startup_info()
if not l_0_9 or not l_0_9.ppid then
  return mp.CLEAN
end
local l_0_10 = bm.get_imagepath()
local l_0_11, l_0_12 = Infrastructure_FindWebServerAncestor(l_0_10, l_0_9.ppid)
if not l_0_11 then
  return mp.CLEAN
end
local l_0_13 = Infrastructure_GetIISWebWriteContext(l_0_8, l_0_11, l_0_12)
local l_0_14, l_0_15 = safeJsonSerialize(l_0_13)
if type(l_0_14) ~= "string" or l_0_14 == "" then
  bm.add_related_string("WebWriteEvidenceError", l_0_15 or "Failed to serialize IIS context", bm.RelatedStringBMReport)
  return mp.CLEAN
end
local l_0_16, l_0_17 = safeJsonSerialize(l_0_6, 200)
if type(l_0_16) ~= "string" or l_0_16 == "" then
  bm.add_related_string("WebWriteEvidenceError", l_0_17 or "Failed to serialize seed evidence", bm.RelatedStringBMReport)
  return mp.CLEAN
end
local l_0_18 = false
for l_0_19, l_0_20 in ipairs(l_0_6) do
  if l_0_20.Queue == "ServerContainmentDetectionSeeds" then
    l_0_18 = true
    break
  end
end
if not l_0_18 then
  local l_0_21, l_0_22 = safeJsonSerialize({
    FilePath = l_0_3,
    WouldBlockFile = l_0_8,
    Writer = l_0_10,
    ServerAncestor = l_0_11,
    SeedEvidence = l_0_16,
    SeedScore = tostring(l_0_7),
    IISPathContext = l_0_14,
    ContextScoreBonus = tostring(l_0_13.Bonus),
    CombinedScore = tostring(l_0_7 + l_0_13.Bonus),
    Mode = "TelemetryOnly;WindowDays=1;SameDirectory=true;Event=BM_CreateFile"
  })
  if type(l_0_21) ~= "string" or l_0_21 == "" then
    bm.add_related_string("WebWriteEvidenceError", l_0_22 or "Failed to serialize lowfi payload", bm.RelatedStringBMReport)
    return mp.CLEAN
  end
  bm.trigger_sig("PostCompromiseWebWriteLowfi", l_0_21)
  return mp.CLEAN
end
bm.add_related_string("WouldBlockFile", l_0_8, bm.RelatedStringBMReport)
bm.add_related_string("Writer", l_0_10, bm.RelatedStringBMReport)
bm.add_related_string("ServerAncestor", l_0_11, bm.RelatedStringBMReport)
bm.add_related_string("SeedEvidence", l_0_16, bm.RelatedStringBMReport)
bm.add_related_string("SeedScore", tostring(l_0_7), bm.RelatedStringBMReport)
bm.add_related_string("IISPathContext", l_0_14, bm.RelatedStringBMReport)
bm.add_related_string("ContextScoreBonus", tostring(l_0_13.Bonus), bm.RelatedStringBMReport)
bm.add_related_string("CombinedScore", tostring(l_0_7 + l_0_13.Bonus), bm.RelatedStringBMReport)
bm.add_related_string("Mode", "TelemetryOnly;WindowDays=1;SameDirectory=true;Event=BM_CreateFile", bm.RelatedStringBMReport)
bm.add_related_file(l_0_3)
return mp.INFECTED
