-- Threat: !InfrastructureShared
-- Name: a1b322dc787c
-- Type: 21

local l_0_0 = {
  ["cmd.exe"] = true,
  ["powershell.exe"] = true,
  ["pwsh.exe"] = true,
  ["curl.exe"] = true,
  ["wget.exe"] = true,
  ["certutil.exe"] = true,
  ["bitsadmin.exe"] = true,
  ["cscript.exe"] = true,
  ["wscript.exe"] = true,
  ["mshta.exe"] = true
}
local l_0_1 = string.lower(bm.get_imagepath() or "")
local l_0_2 = string.match(l_0_1, "([^\\]+)$") or l_0_1
local l_0_3 = {
  ["w3wp.exe"] = true,
  ["sqlservr.exe"] = true,
  ["php-cgi.exe"] = true,
  ["php.exe"] = true,
  ["tomcat.exe"] = true,
  ["tomcat7.exe"] = true,
  ["tomcat8.exe"] = true,
  ["tomcat9.exe"] = true,
  ["tomcat10.exe"] = true,
  ["tomcat11.exe"] = true,
  ["httpd.exe"] = true,
  ["nginx.exe"] = true,
  ["java.exe"] = true,
  ["javaw.exe"] = true,
  ["sqlagent.exe"] = true,
  ["svchost.exe"] = true,
  ["services.exe"] = true,
  ["lsass.exe"] = true,
  ["wininit.exe"] = true,
  ["csrss.exe"] = true,
  ["smss.exe"] = true,
  ["winlogon.exe"] = true,
  ["inetinfo.exe"] = true,
  ["dns.exe"] = true,
  ["ntds.exe"] = true,
  ["dfsrs.exe"] = true,
  ["ismserv.exe"] = true,
  ["microsoft.exchange.store.worker.exe"] = true,
  ["msexchangetransport.exe"] = true
}
if l_0_3[l_0_2] or not l_0_0[l_0_2] then
  return mp.CLEAN
end
bm.add_related_string("SafeKillTarget", l_0_2, bm.RelatedStringBMReport)
local l_0_4 = this_sigattrlog[5]
if not (type(l_0_4) == "table" and l_0_4.matched) or type(l_0_4.utf8p2) ~= "string" then
  return mp.CLEAN
end
local l_0_5 = string.lower(l_0_4.utf8p2)
if string.find(l_0_5, "/metadata/identity/oauth2/token", 1, true) or string.find(l_0_5, "/latest/meta-data/iam/security-credentials", 1, true) or string.find(l_0_5, "/computemetadata/v1/instance/service-accounts", 1, true) then
  bm.add_related_string("ImdsTokenRequest", "metadata-token-path", bm.RelatedStringBMReport)
  return mp.INFECTED
end
return mp.CLEAN
