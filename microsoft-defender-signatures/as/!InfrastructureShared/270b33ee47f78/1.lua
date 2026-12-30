-- Threat: !InfrastructureShared
-- Name: 270b33ee47f78
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = bm.get_current_process_startup_info()
if type(l_0_0) ~= "table" or type(l_0_0.ppid) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = type(l_0_0.command_line) == "string" and #l_0_0.command_line < 4096 and string.lower(l_0_0.command_line) or ""
if string.find(l_0_1, "dspmqver", 1, true) or string.find(l_0_1, "--eoim", 1, true) or string.find(l_0_1, "--enable-speech-input", 1, true) or string.find(l_0_1, "cacls", 1, true) then
  return mp.CLEAN
end
if string.find(l_0_1, " -s -nologo", 1, true) or string.find(l_0_1, " -version 5.1 -s ", 1, true) or string.find(l_0_1, "azd auth", 1, true) or string.find(l_0_1, "java -jar", 1, true) then
  return mp.CLEAN
end
if string.find(l_0_1, "az account get-access-token", 1, true) and not string.find(l_0_1, "[&|<>]") then
  return mp.CLEAN
end
local l_0_2 = string.lower(bm.get_imagepath() or "")
local l_0_3 = string.match(l_0_2, "([^\\]+)$") or ""
local l_0_4 = {
  ["whoami.exe"] = true,
  ["systeminfo.exe"] = true,
  ["tasklist.exe"] = true,
  ["nltest.exe"] = true,
  ["mshta.exe"] = true
}
local l_0_6 = l_0_4[l_0_3] == true
if not l_0_6 then
  for l_0_7, l_0_8 in ipairs({
    "whoami",
    "ipconfig",
    "systeminfo",
    "tasklist",
    "nltest",
    "net user",
    "net1 user",
    "net group",
    "net localgroup",
    "query user",
    "quser",
    "wmic process",
    "wmic computersystem",
    "process call create",
    " -enc ",
    " -e ",
    "-encodedcommand",
    "frombase64string",
    "downloadstring",
    "downloadfile",
    "invoke-webrequest",
    "iwr ",
    "urlcache",
    "-decode",
    "bitsadmin",
    "http://",
    "https://",
    "taskkill",
    "add-mppreference"
  }) do
    if string.find(l_0_1, l_0_8, 1, true) then
      l_0_6 = true
      break
    end
  end
end
if not l_0_6 then
  return mp.CLEAN
end
local l_0_9, l_0_10 = pcall(mp.GetParentProcInfo, l_0_0.ppid)
if not l_0_9 or type(l_0_10) ~= "table" or type(l_0_10.image_path) ~= "string" or type(l_0_10.ppid) ~= "string" then
  return mp.CLEAN
end
if string.lower(string.sub(l_0_10.image_path, -17)) ~= "\\inetsrv\\w3wp.exe" then
  return mp.CLEAN
end
local l_0_11 = MpCommon.GetCurrentTimeT()
if type(l_0_11) ~= "number" then
  return mp.CLEAN
end
local l_0_12
for l_0_13 = 0, 10 do
  local l_0_14, l_0_15 = pcall(MpCommon.RollingQueueQueryKey, "IISNemesCompile_v2", l_0_10.ppid .. "|" .. tostring(l_0_11 - l_0_13))
  if l_0_14 and type(l_0_15) == "table" then
    l_0_12 = l_0_13
    break
  end
end
if l_0_12 == nil then
  return mp.CLEAN
end
bm.add_related_string("IISNemesCompileToChildSec", tostring(l_0_12), bm.RelatedStringBMReport)
TrackPidAndTechniqueBM("BM", "T1505.003", "IISNemesCompileChild")
return mp.INFECTED
