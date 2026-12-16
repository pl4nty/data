-- Threat: !InfrastructureShared
-- Name: 8db3fd114db3
-- Type: 21

local l_0_0 = {
  ["cmd.exe"] = true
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
if not (l_0_4 ~= nil and l_0_4.matched) or l_0_4.utf8p2 == nil then
  return mp.CLEAN
end
local l_0_5 = string.lower(l_0_4.utf8p2)
if #l_0_5 < 32 then
  return mp.CLEAN
end
local l_0_6 = {}
for l_0_7, l_0_8, l_0_9 in string.gmatch(l_0_5, "()%f[%w]echo%s+[\"']?(%x+)[\"']?()") do
  local l_0_10 = l_0_5:sub(l_0_9, l_0_9)
  if #l_0_8 == 8 and l_0_10:match("[;&%s]") then
    local l_0_11 = l_0_8:sub(1, 4)
    l_0_6[l_0_11] = l_0_6[l_0_11] and l_0_6[l_0_11] ~= l_0_8 and "*" or l_0_8
  elseif #l_0_8 == 12 and not l_0_10:match("[%w_]") then
    local l_0_12 = l_0_6[l_0_8:sub(9)]
    local l_0_13 = l_0_7 - 1
    while 0 < l_0_13 and l_0_5:sub(l_0_13, l_0_13):match("%s") do
      l_0_13 = l_0_13 - 1
    end
    if l_0_12 and l_0_12 ~= l_0_8:sub(1, 8) and 0 < l_0_13 and l_0_5:sub(l_0_13, l_0_13):match("[;&]") then
      bm.add_related_string("ArtexHexFrame", "paired", bm.RelatedStringBMReport)
      return mp.INFECTED
    end
  end
end
return mp.CLEAN
