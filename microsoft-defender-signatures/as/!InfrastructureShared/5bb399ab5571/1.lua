-- Threat: !InfrastructureShared
-- Name: 5bb399ab5571
-- Type: 21

local l_0_0 = string.match(string.lower(bm.get_imagepath() or ""), "([^\\]+)$") or ""
if l_0_0 == "servicemodelreg.exe" or l_0_0 == "sqlwriter.exe" or string.match(l_0_0, "^veeam") then
  return mp.CLEAN
end
local l_0_1 = {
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
  ["ufiler.exe"] = true,
  ["bccrawler3.exe"] = true,
  ["crowdcrawlerworker.exe"] = true
}
if l_0_1[l_0_0] or string.find(l_0_0, "torrent", 1, true) or string.find(l_0_0, "skype.async.urlp", 1, true) then
  return mp.CLEAN
end
local l_0_2 = this_sigattrlog[1]
if l_0_2 ~= nil and l_0_2.matched then
  return mp.INFECTED
end
local l_0_3 = {
  ["httpd.exe"] = true,
  ["nginx.exe"] = true,
  ["caddy.exe"] = true,
  ["traefik.exe"] = true,
  ["stunnel.exe"] = true,
  ["html5service.exe"] = true,
  ["mt5access64.exe"] = true,
  ["lorenz.reverseproxy.exe"] = true,
  ["java.exe"] = true,
  ["tomcat9.exe"] = true,
  ["tomcat10.exe"] = true,
  ["tomcat11.exe"] = true,
  ["vpnserver_x64.exe"] = true,
  ["sqlwriter.exe"] = true,
  system = true,
  ["ntoskrnl.exe"] = true,
  ["tnslsnr.exe"] = true,
  ["oracle.exe"] = true
}
if l_0_3[l_0_0] or string.match(l_0_0, "^tomcat%d*%.exe$") then
  return mp.CLEAN
end
return mp.INFECTED
