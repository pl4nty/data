-- Threat: !InfrastructureShared
-- Name: 8fd77c10e490
-- Type: 21

local l_0_0 = mp.hstr_full_log()
if l_0_0 == nil then
  return mp.CLEAN
end
local l_0_1 = l_0_0[2].matched or l_0_0[3].matched or l_0_0[4].matched or l_0_0[5].matched
if not (l_0_0[1].matched and l_0_1) or not l_0_0[6].matched then
  return mp.CLEAN
end
local l_0_2 = mp.GetScannedPPID()
if type(l_0_2) ~= "string" or l_0_2 == "" then
  return mp.CLEAN
end
local l_0_3 = mp.GetProcessCommandLine(l_0_2)
if type(l_0_3) ~= "string" or l_0_3 == "" then
  return mp.CLEAN
end
l_0_3 = string.lower(l_0_3)
if not MpCommon.StringRegExpSearch("curl(?:\\.exe)?[\"']?\\s+", l_0_3) then
  return mp.CLEAN
end
local l_0_4 = {
  "(?:^|[\\s\"';&|])(?:-[a-z]*o|--output(?:=|\\s))\\s*[^\\s\"']*(?:\\\\appdata\\\\local\\\\temp\\\\|\\\\windows\\\\temp\\\\|%temp%\\\\|%tmp%\\\\)(?:[^\\s\"']*\\\\)?([^\\s\\\\\"']+\\.ps1)(?=$|[\\s&|;\"])",
  "(?:^|[\\s\"';&|])(?:-[a-z]*o|--output(?:=|\\s))\\s*\"[^\"]*(?:\\\\appdata\\\\local\\\\temp\\\\|\\\\windows\\\\temp\\\\|%temp%\\\\|%tmp%\\\\)(?:[^\"]*\\\\)?([^\\\\\"]+\\.ps1)\"",
  "(?:^|[\\s\"';&|])(?:-[a-z]*o|--output(?:=|\\s))\\s*'[^']*(?:\\\\appdata\\\\local\\\\temp\\\\|\\\\windows\\\\temp\\\\|%temp%\\\\|%tmp%\\\\)(?:[^']*\\\\)?([^\\\\']+\\.ps1)'"
}
local l_0_5
for l_0_6, l_0_7 in ipairs(l_0_4) do
  local l_0_8, l_0_9 = MpCommon.StringRegExpSearch(l_0_7, l_0_3)
  if l_0_8 and l_0_9 ~= nil then
    l_0_5 = l_0_9
    break
  end
end
if l_0_5 == nil then
  return mp.CLEAN
end
local l_0_10 = string.match(l_0_5, "^(.+)%.ps1$")
if l_0_10 == nil or not string.find(l_0_10, "%d") then
  return mp.CLEAN
end
local l_0_11, l_0_12 = MpCommon.StringRegExpSearch("(?:^|[\\s\"'])(?:https?:\\/\\/)?(\\d{8,10})(?::\\d{1,5})?\\/", l_0_3)
if not l_0_11 or l_0_12 == nil then
  return mp.CLEAN
end
local l_0_13 = tonumber(l_0_12)
if l_0_13 == nil or l_0_13 < 16777216 or 4294967295 < l_0_13 then
  return mp.CLEAN
end
return mp.INFECTED
