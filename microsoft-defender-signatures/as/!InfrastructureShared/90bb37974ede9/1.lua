-- Threat: !InfrastructureShared
-- Name: 90bb37974ede9
-- Type: 21
-- Includes: WebContainment, LuaFuncHelper

local l_0_0
for l_0_1, l_0_2 in ipairs({
  this_sigattrlog[19] or false,
  this_sigattrlog[20] or false,
  this_sigattrlog[21] or false,
  this_sigattrlog[22] or false,
  this_sigattrlog[23] or false,
  this_sigattrlog[24] or false,
  this_sigattrlog[25] or false,
  this_sigattrlog[26] or false,
  this_sigattrlog[27] or false,
  this_sigattrlog[28] or false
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
local l_0_9 = false
for l_0_10, l_0_11 in ipairs(l_0_6) do
  if l_0_11.Queue == "ServerContainmentDetectionSeeds" then
    l_0_9 = true
    if l_0_11.FilePath == l_0_8 then
      return mp.CLEAN
    end
  end
end
local l_0_12 = bm.get_current_process_startup_info()
if not l_0_12 or not l_0_12.ppid then
  return mp.CLEAN
end
local l_0_13 = bm.get_imagepath()
local l_0_14, l_0_15 = Infrastructure_FindWebServerAncestor(l_0_13, l_0_12.ppid)
if not l_0_14 then
  return mp.CLEAN
end
local l_0_16 = l_0_13:lower():match("([^\\]+)$")
local l_0_17
local l_0_18 = {
  [l_0_12.ppid] = true
}
if l_0_9 then
  if not l_0_0.timestamp or l_0_0.timestamp <= 0 then
    return mp.CLEAN
  end
  l_0_17 = l_0_0.timestamp / 10000000 - 11644473600
  local l_0_19, l_0_20 = bm.get_process_relationships()
  if l_0_19 then
    for l_0_21, l_0_22 in ipairs(l_0_19) do
      if l_0_22.ppid then
        l_0_18[l_0_22.ppid] = true
      end
    end
  end
end
local l_0_23 = false
local l_0_24 = {}
local l_0_25 = 0
for l_0_26, l_0_27 in ipairs(l_0_6) do
  if l_0_27.Queue == "ServerContainmentDetectionSeeds" then
    local l_0_29 = type(l_0_27.ProcessPath) == "string" and l_0_27.ProcessPath:lower():match("([^\\]+)$")
    local l_0_30 = l_0_27.FilePath:lower():match("%.([%w]+)$")
    if l_0_29 == l_0_16 and l_0_30 == l_0_4 and l_0_17 >= l_0_27.ObservedAt and l_0_17 - l_0_27.ObservedAt < 10800 and l_0_18[l_0_27.ProcessId] then
      l_0_23 = true
      l_0_24[#l_0_24 + 1] = l_0_27
      if l_0_25 < l_0_27.Score then
        l_0_25 = l_0_27.Score
      end
    end
  end
end
if l_0_9 and not l_0_23 then
  return mp.CLEAN
end
if l_0_23 then
  l_0_6, l_0_7 = l_0_24, l_0_25
end
local l_0_31 = Infrastructure_GetIISWebWriteContext(l_0_8, l_0_14, l_0_15)
local l_0_32 = l_0_31 and l_0_31.Bonus or 0
local l_0_33 = l_0_31 and safeJsonSerialize(l_0_31)
local l_0_34 = safeJsonSerialize(l_0_6, 200)
if not l_0_34 or l_0_34 == "" then
  return mp.CLEAN
end
if not l_0_23 then
  local l_0_35 = safeJsonSerialize({
    FilePath = l_0_3,
    WouldBlockFile = l_0_8,
    Writer = l_0_13,
    ServerAncestor = l_0_14,
    SeedEvidence = l_0_34,
    SeedScore = tostring(l_0_7),
    IISPathContext = l_0_33,
    ContextScoreBonus = tostring(l_0_32),
    CombinedScore = tostring(l_0_7 + l_0_32),
    Mode = "TelemetryOnly;WindowDays=1;SameDirectory=true;Event=BM_CreateFile"
  })
  if not l_0_35 or l_0_35 == "" then
    return mp.CLEAN
  end
  bm.trigger_sig("PostCompromiseWebWriteLowfi", l_0_35)
  return mp.CLEAN
end
bm.add_related_string("WouldBlockFile", l_0_8, bm.RelatedStringBMReport)
bm.add_related_string("Writer", l_0_13, bm.RelatedStringBMReport)
bm.add_related_string("ServerAncestor", l_0_14, bm.RelatedStringBMReport)
bm.add_related_string("SeedEvidence", l_0_34, bm.RelatedStringBMReport)
bm.add_related_string("SeedScore", tostring(l_0_7), bm.RelatedStringBMReport)
if l_0_33 and l_0_33 ~= "" then
  bm.add_related_string("IISPathContext", l_0_33, bm.RelatedStringBMReport)
end
bm.add_related_string("ContextScoreBonus", tostring(l_0_32), bm.RelatedStringBMReport)
bm.add_related_string("CombinedScore", tostring(l_0_7 + l_0_32), bm.RelatedStringBMReport)
bm.add_related_string("Mode", "TelemetryOnly;WindowHours=3;SameDirectory=true;SameWriterImage=true;SameProcessOrAncestor=true;SameExtension=true;Event=BM_CreateFile", bm.RelatedStringBMReport)
bm.add_related_file(l_0_3)
return mp.INFECTED
