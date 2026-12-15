-- Threat: !InfrastructureShared
-- Name: 269d7d12c48f5
-- Type: 21
-- Includes: BMLuaLib

local l_0_0 = mp.hstr_full_log()
if type(l_0_0) ~= "table" then
  return mp.CLEAN
end
local l_0_1 = l_0_0[1].matched or l_0_0[2].matched or l_0_0[3].matched or l_0_0[4].matched or l_0_0[5].matched or l_0_0[6].matched or l_0_0[7].matched or l_0_0[8].matched or l_0_0[9].matched or l_0_0[11].matched
local l_0_2 = l_0_0[13].matched and l_0_0[14].matched
local l_0_3 = l_0_0[16].matched or l_0_0[17].matched or l_0_0[18].matched or l_0_0[19].matched
local l_0_4 = l_0_0[15].matched and l_0_3
local l_0_5 = l_0_0[10].matched and (l_0_2 or l_0_4)
if not l_0_1 and not l_0_5 then
  return mp.CLEAN
end
local l_0_6 = mp.GetParentProcInfo()
if type(l_0_6) ~= "table" or type(l_0_6.image_path) ~= "string" then
  return mp.CLEAN
end
local l_0_7 = string.match(string.lower(l_0_6.image_path), "[^\\/]+$")
if l_0_7 ~= "php-cgi.exe" and l_0_7 ~= "w3wp.exe" and l_0_7 ~= "iisexpress.exe" then
  return mp.CLEAN
end
local l_0_8 = mp.GetScannedPPID()
if type(l_0_8) ~= "string" or l_0_8 == "" then
  return mp.CLEAN
end
local l_0_9 = mp.GetProcessCommandLine(l_0_8)
if type(l_0_9) ~= "string" or l_0_9 == "" or 32768 < #l_0_9 then
  return mp.CLEAN
end
local l_0_10 = {
  "whoami",
  "echo \"===",
  "hello_",
  "marker_",
  "webhook.site",
  "probe.txt",
  "zz.txt",
  "artx",
  "-probe",
  "JFByb2dyZXNzUHJlZmVyZW5jZT0nU2lsZW50bHlDb250aW51ZSc7ICRFcnJvckFjdGlvblByZWZlcmVuY2U9J0NvbnRpbnVlJwokc2IgPSB7"
}
if not l_0_5 and not contains(l_0_9, l_0_10) then
  return mp.CLEAN
end
local l_0_11 = "cmd.exe\" /c whoami /priv"
if string.sub(string.lower(l_0_9), 1, #l_0_11) == l_0_11 then
  return mp.CLEAN
end
return mp.INFECTED
