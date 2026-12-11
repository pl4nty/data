-- Threat: !InfrastructureShared
-- Name: 18dd7b53ad413
-- Type: 21
-- Includes: BMLuaLib

local l_0_0 = mp.GetParentProcInfo()
if type(l_0_0) ~= "table" or type(l_0_0.image_path) ~= "string" then
  return mp.CLEAN
end
local l_0_1 = string.match(string.lower(l_0_0.image_path), "[^\\/]+$")
if l_0_1 ~= "php-cgi.exe" and l_0_1 ~= "w3wp.exe" and l_0_1 ~= "iisexpress.exe" then
  return mp.CLEAN
end
local l_0_2 = mp.GetScannedPPID()
if type(l_0_2) ~= "string" or l_0_2 == "" then
  return mp.CLEAN
end
local l_0_3 = mp.GetProcessCommandLine(l_0_2)
if type(l_0_3) ~= "string" or l_0_3 == "" or 32768 < #l_0_3 then
  return mp.CLEAN
end
local l_0_4 = {
  "whoami",
  "echo \"===",
  "hello_",
  "marker_",
  "webhook.site",
  "probe.txt",
  "zz.txt",
  "artx",
  "-probe",
  ".b64",
  "JFByb2dyZXNzUHJlZmVyZW5jZT0nU2lsZW50bHlDb250aW51ZSc7ICRFcnJvckFjdGlvblByZWZlcmVuY2U9J0NvbnRpbnVlJwokc2IgPSB7"
}
if not contains(l_0_3, l_0_4) then
  return mp.CLEAN
end
local l_0_5 = "cmd.exe\" /c whoami /priv"
if string.sub(string.lower(l_0_3), 1, #l_0_5) == l_0_5 then
  return mp.CLEAN
end
return mp.INFECTED
