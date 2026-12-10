-- Threat: !InfrastructureShared
-- Name: 27d742b9dd93
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 20 or 4096 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.lower(l_0_1)
if not string.find(l_0_2, "openssl", 1, true) and not string.find(l_0_2, "keytool", 1, true) then
  return mp.CLEAN
end
if MpCommon.StringRegExpSearch("(?i)(?:-subj|-dname)\\s+(?:\"[^\"]*|'[^']*|[^\\s\"']*)(?:\\.\\./){2,}", l_0_1) then
  return mp.INFECTED
end
if MpCommon.StringRegExpSearch("(?i)(?:-subj|-dname)\\s+(?:\"[^\"]*|'[^']*|[^\\s\"']*)(?:\\$\\{jndi:|\\$\\{\\$\\{|\\$\\{(?:env|sys|lower|upper|date|java):)", l_0_1) then
  return mp.INFECTED
end
if MpCommon.StringRegExpSearch("(?i)(?:-subj|-dname)\\s+(?:\"[^\"]*|'[^']*|[^\\s\"']*)(?:cn|o|ou)=(?:[a-z0-9-]+\\.)*(?:zz[a-z]?[0-9]{4,7}|zzq[0-9]{3,7}|[a-z]{2,6}_i[0-9]{3,7}|artx_?[0-9]{3,7})(?:[_-]?[a-z0-9]{0,12})(?:$|[/,\"'\\s])", l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
