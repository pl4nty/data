-- Threat: !InfrastructureShared
-- Name: b9b3d1d2b979
-- Type: 21

local l_0_0 = {
  ["certutil.exe"] = true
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
local l_0_4
if this_sigattrlog[5] and this_sigattrlog[5].matched then
  l_0_4 = this_sigattrlog[5].utf8p2
elseif this_sigattrlog[6] and this_sigattrlog[6].matched then
  l_0_4 = this_sigattrlog[6].utf8p2
end
if l_0_4 == nil then
  return mp.CLEAN
end
l_0_4 = string.lower(l_0_4)
local l_0_5 = string.match(l_0_4, "%s[%-/]decode%s+(.+)$")
if not l_0_5 then
  return mp.CLEAN
end

local function l_0_6(l_1_0)
  if string.sub(l_1_0, 1, 1) == "\"" then
    return string.match(l_1_0, "^\"([^\"]+)\"(%s.*)$")
  end
  return string.match(l_1_0, "^([^%s\"]+)(%s.*)$")
end

local l_0_7, l_0_8 = l_0_6(l_0_5 .. " ")
if not l_0_8 then
  return mp.CLEAN
end
local l_0_9, l_0_10 = l_0_6((l_0_8:gsub("^%s+", "")))
if not l_0_10 or string.find(l_0_10, "%S") then
  return mp.CLEAN
end
if l_0_7 == nil or l_0_9 == nil then
  return mp.CLEAN
end
local l_0_11 = string.match(l_0_9, "%.([%w]+)$")
local l_0_12 = {
  aspx = true,
  ashx = true,
  asmx = true,
  asp = true,
  jsp = true,
  jspx = true,
  php = true,
  phtml = true,
  cshtml = true
}
if l_0_11 == nil or not l_0_12[l_0_11] then
  return mp.CLEAN
end
if string.find(l_0_9, "\\windows\\system32\\", 1, true) then
  return mp.CLEAN
end
bm.add_related_string("WebshellDecodedPage", l_0_9, bm.RelatedStringBMReport)
bm.add_related_string("WebshellEncodedSource", l_0_7, bm.RelatedStringBMReport)
if sysio.IsFileExists(l_0_9) then
  bm.add_related_file(l_0_9)
end
if sysio.IsFileExists(l_0_7) then
  bm.add_related_file(l_0_7)
end
return mp.INFECTED
