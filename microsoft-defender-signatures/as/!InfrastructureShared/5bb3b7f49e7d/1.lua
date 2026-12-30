-- Threat: !InfrastructureShared
-- Name: 5bb3b7f49e7d
-- Type: 21

local l_0_0 = string.lower(bm.get_imagepath() or "")
local l_0_1 = string.match(l_0_0, "([^\\]+)$") or l_0_0
local l_0_2 = {
  ["utorrent.exe"] = true,
  ["utweb.exe"] = true,
  ["bittorrent.exe"] = true,
  ["btweb.exe"] = true,
  ["qbittorrent.exe"] = true,
  ["bitcomet.exe"] = true,
  ["bitcomet_x64.exe"] = true,
  ["mediaget.exe"] = true,
  ["gamecenter.exe"] = true,
  ["transmission-qt.exe"] = true,
  ["tixati.exe"] = true,
  ["deluge.exe"] = true,
  ["aria2c.exe"] = true,
  ["thunder.exe"] = true,
  ["steam.exe"] = true,
  ["zona.exe"] = true,
  ["biglybt.exe"] = true,
  ["ufiler.exe"] = true
}
if l_0_2[l_0_1] or string.find(l_0_1, "torrent", 1, true) or string.find(l_0_0, "\\workbuddy\\", 1, true) or string.find(l_0_0, "\\warthunder\\", 1, true) then
  return mp.CLEAN
end
local l_0_3 = {
  ["w3wp.exe"] = true,
  ["sqlservr.exe"] = true,
  ["sqlagent.exe"] = true,
  ["java.exe"] = true,
  ["javaw.exe"] = true,
  ["httpd.exe"] = true,
  ["nginx.exe"] = true,
  ["php-cgi.exe"] = true,
  ["php.exe"] = true,
  ["postgres.exe"] = true,
  ["mysqld.exe"] = true,
  ["coldfusion.exe"] = true,
  ["node.exe"] = true,
  ["svchost.exe"] = true,
  ["lsass.exe"] = true,
  ["services.exe"] = true,
  ["dns.exe"] = true,
  system = true,
  ["ntoskrnl.exe"] = true
}
if l_0_3[l_0_1] or string.match(l_0_1, "^tomcat%d*%.exe$") then
  return mp.CLEAN
end
return mp.INFECTED
