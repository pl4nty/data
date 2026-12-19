-- Threat: !InfrastructureShared
-- Name: 128b33e6863c9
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
  ["transmission-qt.exe"] = true,
  ["mediaget.exe"] = true,
  ["zona.exe"] = true,
  ["thunder.exe"] = true,
  ["downloadsdkserver.exe"] = true,
  ["xmp.exe"] = true,
  ["fdm.exe"] = true,
  ["ufiler.exe"] = true,
  ["utorria.exe"] = true,
  ["tixati.exe"] = true,
  ["fopnu.exe"] = true,
  ["azureus.exe"] = true,
  ["biglybt.exe"] = true,
  ["frostwire.exe"] = true,
  ["deluge.exe"] = true,
  ["deluged.exe"] = true,
  ["emule.exe"] = true,
  ["aria2c.exe"] = true,
  ["aria2-next.exe"] = true,
  ["picotorrent.exe"] = true,
  ["aztorrent.exe"] = true,
  ["xfp2p.exe"] = true,
  ["bitspirit.exe"] = true,
  ["dstudio.exe"] = true,
  ["hitomi_downloader_gui.exe"] = true,
  ["gamecenter.exe"] = true,
  ["kugou.exe"] = true,
  ["kgservice.exe"] = true,
  ["steam.exe"] = true,
  ["rustclient.exe"] = true,
  ["left4dead2.exe"] = true,
  ["dontstarve_steam_x64.exe"] = true,
  ["dontstarve_steam.exe"] = true,
  ["mindustry.exe"] = true,
  ["lgc.exe"] = true,
  ["mgl.exe"] = true,
  ["wgc.exe"] = true,
  ["astrumplay.exe"] = true,
  ["gameinstallerpro.exe"] = true,
  ["hydra.exe"] = true,
  ["hgridengine.exe"] = true,
  ["qykernel.exe"] = true,
  ["baidunetdiskhost.exe"] = true,
  ["geth.exe"] = true,
  ["nethermind.exe"] = true,
  ["bitcoind.exe"] = true,
  ["bitcoin-qt.exe"] = true,
  ["ipfs.exe"] = true,
  ["honeygain.exe"] = true,
  ["xray.exe"] = true,
  ["sing-box.exe"] = true,
  ["verge-mihomo.exe"] = true,
  ["flclash.exe"] = true,
  ["happ.exe"] = true,
  ["leishensdk.exe"] = true,
  ["vpnclient_x64.exe"] = true,
  ["rave.exe"] = true,
  ["byteconnect-dl.exe"] = true,
  ["byteconnect-desktop.exe"] = true,
  ["wmini.exe"] = true,
  ["wnmoniter.exe"] = true,
  ["wtip.exe"] = true,
  ["kittend.exe"] = true,
  ["deskrest.exe"] = true,
  ["massiveengine.exe"] = true,
  ["nddsmart.printerdatacollector.discovery.exe"] = true
}
if l_0_2[l_0_1] or string.find(l_0_1, "torrent", 1, true) or string.find(l_0_1, "skype.async.urlp", 1, true) or string.find(l_0_0, "\\steamapps\\", 1, true) or string.find(l_0_0, "\\thunder network\\", 1, true) then
  return mp.CLEAN
end
if l_0_1 == "brooklyngatewayservice.exe" or l_0_1 == "com.docker.backend.exe" then
  return mp.CLEAN
end
if l_0_1 == "tcpbridge.exe" or l_0_1 == "html5service.exe" then
  return mp.CLEAN
end
bm.add_related_string("ArtexInfraTier", "T1-inbound", bm.RelatedStringBMReport)
return mp.INFECTED
