-- Threat: !InfrastructureShared
-- Name: 95d7179b648c
-- Type: 21

local l_0_0 = mp.GetScannedPPID()
if type(l_0_0) ~= "string" or l_0_0 == "" then
  return mp.CLEAN
end
local l_0_1 = mp.GetProcessCommandLine(l_0_0)
if type(l_0_1) ~= "string" or #l_0_1 < 16 or 4096 < #l_0_1 then
  return mp.CLEAN
end
local l_0_2 = string.match(l_0_1, "^%s*\"?([^%s\"]+)")
local l_0_3 = l_0_2 and string.lower(string.match(l_0_2, "([^/\\]+)$") or l_0_2) or ""
local l_0_4 = {
  sh = true,
  bash = true,
  dash = true,
  zsh = true,
  ksh = true,
  ksh93 = true,
  ash = true,
  busybox = true,
  getent = true,
  nslookup = true,
  dig = true,
  host = true,
  ping = true,
  ping6 = true,
  wine = true,
  env = true,
  timeout = true,
  nohup = true,
  su = true,
  sudo = true
}
if not l_0_4[l_0_3] then
  return mp.CLEAN
end
if MpCommon.StringRegExpSearch("(?i)(?:^|[\\s;&|('\"])(?:getent\\s+hosts|nslookup|dig|host)\\s+[^|;&]*(?:\\$\\(|`)\\s*(?:psql|mysql|mariadb|sqlite3|sqlcmd|mongo(?:sh)?|redis-cli)\\b", l_0_1) and MpCommon.StringRegExpSearch("(?i)[)`]\\.[a-z0-9-]{1,63}\\.[a-z0-9.-]*[a-z]{2,}", l_0_1) then
  return mp.INFECTED
end
local l_0_5 = "(?i)(?:^|[\\s;&|('\"`/])(?:getent\\s+hosts|nslookup|dig|host|ping)\\s+[^|;&]*\\.(?:oast\\.(?:fun|pro|live|site|online|me)|interact\\.sh|oastify\\.com|burpcollaborator\\.net|dnslog\\.cn|ceye\\.io|dnslog\\.link|requestrepo\\.com)\\b"
if MpCommon.StringRegExpSearch(l_0_5, l_0_1) then
  return mp.INFECTED
end
return mp.CLEAN
