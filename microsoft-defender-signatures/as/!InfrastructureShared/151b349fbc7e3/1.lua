-- Threat: !InfrastructureShared
-- Name: 151b349fbc7e3
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = ""
local l_0_1 = ""
if this_sigattrlog[6].matched then
  if type(this_sigattrlog[6].utf8p2) ~= "string" then
    return mp.CLEAN
  end
  l_0_0 = string.lower(this_sigattrlog[6].utf8p2)
  l_0_1 = "cmd"
elseif this_sigattrlog[7].matched then
  if type(this_sigattrlog[7].utf8p2) ~= "string" then
    return mp.CLEAN
  end
  l_0_0 = string.lower(this_sigattrlog[7].utf8p2)
  l_0_1 = "ps"
elseif this_sigattrlog[8].matched then
  if type(this_sigattrlog[8].utf8p2) ~= "string" then
    return mp.CLEAN
  end
  l_0_0 = string.lower(this_sigattrlog[8].utf8p2)
  l_0_1 = "ps"
else
  return mp.CLEAN
end
if l_0_1 == "cmd" and string.find(l_0_0, "2>&1", 1, true) and string.find(l_0_0, "echo ", 1, true) then
  TrackPidAndTechniqueBM("BM", "T1059.003", "OffSecAIStructuredCommand")
  return mp.INFECTED
end
if l_0_1 == "cmd" and string.find(l_0_0, "reg save", 1, true) and (string.find(l_0_0, "hklm\\sam", 1, true) or string.find(l_0_0, "hklm\\system", 1, true) or string.find(l_0_0, "hklm\\security", 1, true)) then
  TrackPidAndTechniqueBM("BM", "T1003.002", "OffSecAIHiveExport")
  return mp.INFECTED
end
if l_0_1 == "cmd" and string.find(l_0_0, "certutil", 1, true) and string.find(l_0_0, "-decode", 1, true) then
  TrackPidAndTechniqueBM("BM", "T1027", "OffSecAIEncodedStage")
  return mp.INFECTED
end
if l_0_1 == "ps" and string.find(l_0_0, "downloadstring", 1, true) and (string.find(l_0_0, "iex", 1, true) or string.find(l_0_0, "invoke-expression", 1, true)) then
  TrackPidAndTechniqueBM("BM", "T1059.001", "OffSecAIDownloadExecution")
  return mp.INFECTED
end
if l_0_1 == "cmd" and string.find(l_0_0, "schtasks", 1, true) and string.find(l_0_0, "/create", 1, true) and string.find(l_0_0, "/s ", 1, true) then
  TrackPidAndTechniqueBM("BM", "T1053.005", "OffSecAIRemoteTask")
  return mp.INFECTED
end
if l_0_1 == "cmd" and (string.find(l_0_0, "cmdkey", 1, true) or string.find(l_0_0, "net use", 1, true) and string.find(l_0_0, "/user:", 1, true)) then
  TrackPidAndTechniqueBM("BM", "T1078", "OffSecAICredentialedAccess")
  return mp.INFECTED
end
if l_0_1 == "ps" and (string.find(l_0_0, "-enc ", 1, true) or string.find(l_0_0, "-encodedcommand ", 1, true)) then
  TrackPidAndTechniqueBM("BM", "T1059.001", "OffSecAIEncodedPowerShell")
  return mp.INFECTED
end
return mp.CLEAN
