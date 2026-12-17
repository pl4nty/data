-- Threat: !InfrastructureShared
-- Name: 12cd72d17ecc1
-- Type: 21
-- Includes: TechniqueTracker

local l_0_0 = mp.GetScannedPPID()
if not l_0_0 or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = MpCommon.GetImagePathFromPid(l_0_0)
if type(l_0_1) ~= "string" then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1):match("([^\\]+)$")
local l_0_3 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_3) ~= "string" or l_0_3 == "" then
  return mp.CLEAN
end
local l_0_4 = string.lower(l_0_3)
local l_0_6 = l_0_2 == "mshta.exe" or l_0_2 == "wget.exe"
if l_0_2 == "powershell.exe" then
  l_0_6 = string.find(l_0_4, "urldecode", 1, true) or string.find(l_0_4, "encodedcommand", 1, true)
elseif l_0_2 == "net.exe" or l_0_2 == "net1.exe" then
  l_0_6 = string.find(l_0_4, "/add", 1, true)
elseif l_0_2 == "netsh.exe" then
  l_0_6 = string.find(l_0_4, "add", 1, true) or string.find(l_0_4, "delete", 1, true)
elseif l_0_2 == "cmd.exe" then
  l_0_6 = MpCommon.StringRegExpSearch("http.{0,4}:[\\\\/]", l_0_4)
end
if not l_0_6 then
  return mp.CLEAN
end
local l_0_7, l_0_8 = IsProcNameInParentProcessTree("cmdhstr", "\\w3wp.exe")
if not l_0_7 then
  return mp.CLEAN
end
local l_0_9 = mp.GetProcessCommandLine(l_0_8)
if type(l_0_9) == "string" then
  l_0_9 = string.lower(l_0_9)
  local l_0_10, l_0_11 = MpCommon.StringRegExpSearch("-ap\\s+\\\"[^\\\"]+", l_0_9)
  if string.find(l_0_9, "powershell", 1, true) and l_0_11 and string.find(l_0_11, "wiz", 1, true) then
    return mp.CLEAN
  end
end
local l_0_12, l_0_13 = MpCommon.StringRegExpSearch("(?i)(?:FromBase64String\\(\\s*['\"]+|\\s+-enc\\s+|\\s+-e\\s+|\\s+-encodedcommand\\s+)([^\\s'\"\\)]{35,})", l_0_3)
if l_0_12 then
  local l_0_14 = MpCommon.Base64Decode(l_0_13)
  if l_0_14 and string.find(l_0_14, "ErrorActionPreference", 1, true) then
    return mp.CLEAN
  end
end
return mp.INFECTED
