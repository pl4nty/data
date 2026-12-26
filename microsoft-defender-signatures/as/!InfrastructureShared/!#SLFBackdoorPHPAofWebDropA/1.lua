-- Threat: !InfrastructureShared
-- Name: !#SLF:Backdoor:PHP/AofWebDrop.A
-- Type: 13
-- MpAttributes: RPF:TopLevelFile & MpOnCloseNewlyCreatedHintRtpScan & SCRIPT:HasPHPHeaderTag.A & SCPT:PHPReq & SCPT:PHPexec & !SCPT:PHPCleanHint

local l_0_0 = mp.getfilename(mp.bitor(mp.FILEPATH_QUERY_FNAME, mp.FILEPATH_QUERY_LOWERCASE))
if l_0_0 ~= "dbx.php" and l_0_0 ~= "relay.php" and l_0_0 ~= "confirm.php" and l_0_0 ~= "confirmation.php" and l_0_0 ~= ".journald-cache.php" and l_0_0 ~= "calc-7d2f9a1c.php" then
  return mp.CLEAN
end
local l_0_1 = mp.get_contextdata(mp.CONTEXT_DATA_PROCESSNAME)
if type(l_0_1) ~= "string" then
  return mp.CLEAN
end
if versioning.GetHostOsType() == 1 then
  l_0_1 = string.lower(l_0_1)
  if l_0_1 == "php-cgi.exe" then
    local l_0_2 = mp.get_contextdata(mp.CONTEXT_DATA_PROCESSDEVICEPATH)
    if type(l_0_2) ~= "string" or l_0_2 == "" then
      return mp.CLEAN
    end
    l_0_2 = string.lower(l_0_2):gsub("\\", "/")
    if l_0_2:find("/plesk/admin/", 1, true) then
      return mp.CLEAN
    end
  elseif l_0_1 ~= "httpd.exe" and l_0_1 ~= "w3wp.exe" then
    return mp.CLEAN
  end
elseif l_0_1 ~= "php-fpm" and l_0_1 ~= "php-cgi" and l_0_1 ~= "apache2" and l_0_1 ~= "httpd" and not l_0_1:match("^php%-fpm%d+%.%d+$") then
  return mp.CLEAN
end
return mp.INFECTED
